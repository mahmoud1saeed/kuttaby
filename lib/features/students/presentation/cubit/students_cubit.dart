import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../achievements/domain/entities/achievement_type.dart';
import '../../../achievements/domain/entities/student_achievement.dart';
import '../../../achievements/domain/usecases/get_all_achievements_usecase.dart';
import '../../../families/domain/usecases/get_families_usecase.dart';
import '../../../payment_plans/domain/usecases/get_payment_plans_usecase.dart';
import '../../../schedules/domain/usecases/get_schedules_usecase.dart';
import '../../domain/entities/student_enums.dart';
import '../../domain/entities/student_filter.dart';
import '../../domain/usecases/create_student_usecase.dart';
import '../../domain/usecases/get_students_usecase.dart';
import 'students_state.dart';

class StudentsCubit extends Cubit<StudentsState> {
  StudentsCubit({
    required this._getStudents,
    required this._createStudent,
    required this._getSchedules,
    required this._getFamilies,
    required this._getPlans,
    this._getAllAchievements,
  }) : super(const StudentsState());

  final GetStudentsUseCase _getStudents;
  final CreateStudentUseCase _createStudent;
  final GetSchedulesUseCase _getSchedules;
  final GetFamiliesUseCase _getFamilies;
  final GetPaymentPlansUseCase _getPlans;
  final GetAllAchievementsUseCase? _getAllAchievements;

  Future<void> loadAll() async {
    emit(state.copyWith(status: StudentsStatus.loading, clearError: true));
    final schedulesRes = await _getSchedules();
    final familiesRes = await _getFamilies();
    final plansRes = await _getPlans(activeOnly: true);
    final studentsRes = await _getStudents(state.filter);
    final achievementsByStudent = await _loadAchievementsMap();

    final schedules = schedulesRes.dataOrNull ?? state.schedules;
    final families = familiesRes.dataOrNull ?? state.families;
    final plans = plansRes.dataOrNull ?? state.plans;

    studentsRes.fold(
      onSuccess: (items) => emit(
        state.copyWith(
          status: StudentsStatus.loaded,
          students: items,
          schedules: schedules,
          families: families,
          plans: plans,
          achievementsByStudent: achievementsByStudent,
        ),
      ),
      onFailure: (failure) => emit(
        state.copyWith(
          status: StudentsStatus.error,
          schedules: schedules,
          families: families,
          plans: plans,
          achievementsByStudent: achievementsByStudent,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  void setAchievementTypeFilter(AchievementType? type) {
    emit(
      type == null
          ? state.copyWith(clearAchievementTypeFilter: true)
          : state.copyWith(achievementTypeFilter: type),
    );
  }

  Future<Map<int, List<StudentAchievement>>> _loadAchievementsMap() async {
    final useCase = _getAllAchievements;
    if (useCase == null) return state.achievementsByStudent;
    final result = await useCase();
    final rows = result.dataOrNull;
    if (rows == null) return state.achievementsByStudent;
    final map = <int, List<StudentAchievement>>{};
    for (final item in rows) {
      map.putIfAbsent(item.studentId, () => []).add(item);
    }
    return map;
  }

  Future<void> updateFilter(StudentFilter nextFilter) async {
    emit(state.copyWith(filter: nextFilter, clearError: true));
    final result = await _getStudents(nextFilter);
    result.fold(
      onSuccess: (items) =>
          emit(state.copyWith(status: StudentsStatus.loaded, students: items)),
      onFailure: (failure) => emit(
        state.copyWith(
          status: StudentsStatus.error,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  Future<String?> createStudent({
    required String name,
    required int scheduleId,
    String? phone,
    int? familyId,
    int? planId,
    required FeeType feeType,
    double? customAmount,
    DiscountType? discountType,
    double? discountValue,
    String? notes,
  }) async {
    final result = await _createStudent(
      name: name,
      scheduleId: scheduleId,
      phone: phone,
      familyId: familyId,
      planId: planId,
      feeType: feeType,
      customAmount: customAmount,
      discountType: discountType,
      discountValue: discountValue,
      notes: notes,
    );
    return result.fold(
      onSuccess: (_) async {
        await loadAll();
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }
}
