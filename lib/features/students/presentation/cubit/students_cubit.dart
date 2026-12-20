import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../achievements/domain/entities/achievement_type.dart';
import '../../../achievements/domain/entities/student_achievement.dart';
import '../../../achievements/domain/usecases/get_all_achievements_usecase.dart';
import '../../../families/domain/usecases/get_families_usecase.dart';
import '../../../families/domain/usecases/watch_families_changes_usecase.dart';
import '../../../payment_plans/domain/usecases/get_payment_plans_usecase.dart';
import '../../../payment_plans/domain/usecases/watch_payment_plans_changes_usecase.dart';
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
    this._watchFamiliesChanges,
    this._watchPlansChanges,
  }) : super(const StudentsState()) {
    void onUpdate(void _) {
      if (!isClosed) unawaited(loadAll(showLoading: false));
    }

    _familiesSub = _watchFamiliesChanges?.call().listen(onUpdate);
    _plansSub = _watchPlansChanges?.call().listen(onUpdate);
  }

  final GetStudentsUseCase _getStudents;
  final CreateStudentUseCase _createStudent;
  final GetSchedulesUseCase _getSchedules;
  final GetFamiliesUseCase _getFamilies;
  final GetPaymentPlansUseCase _getPlans;
  final GetAllAchievementsUseCase? _getAllAchievements;
  final WatchFamiliesChangesUseCase? _watchFamiliesChanges;
  final WatchPaymentPlansChangesUseCase? _watchPlansChanges;
  StreamSubscription<void>? _familiesSub;
  StreamSubscription<void>? _plansSub;

  Future<void> loadAll({bool showLoading = true}) async {
    if (showLoading) {
      emit(state.copyWith(status: StudentsStatus.loading, clearError: true));
    }
    final schedulesRes = await _getSchedules();
    final familiesRes = await _getFamilies();
    final plansRes = await _getPlans(activeOnly: true);
    final studentsRes = await _getStudents(state.filter);
    final achievements = await _loadAchievementsMap();
    if (isClosed) return;
    final base = state.copyWith(
      schedules: schedulesRes.dataOrNull ?? state.schedules,
      families: familiesRes.dataOrNull ?? state.families,
      plans: plansRes.dataOrNull ?? state.plans,
      achievementsByStudent: achievements,
    );
    studentsRes.fold(
      onSuccess: (items) =>
          emit(base.copyWith(status: StudentsStatus.loaded, students: items)),
      onFailure: (f) => emit(
        base.copyWith(status: StudentsStatus.error, errorMessage: f.message),
      ),
    );
  }

  void setAchievementTypeFilter(AchievementType? type) => emit(
    type == null
        ? state.copyWith(clearAchievementTypeFilter: true)
        : state.copyWith(achievementTypeFilter: type),
  );

  Future<Map<int, List<StudentAchievement>>> _loadAchievementsMap() async {
    final rows = (await _getAllAchievements?.call())?.dataOrNull;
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
    if (isClosed) return;
    result.fold(
      onSuccess: (items) =>
          emit(state.copyWith(status: StudentsStatus.loaded, students: items)),
      onFailure: (f) => emit(
        state.copyWith(status: StudentsStatus.error, errorMessage: f.message),
      ),
    );
  }

  Future<String?> createStudent({
    required String name,
    int? scheduleId,
    String? phone,
    int? familyId,
    int? planId,
    required FeeType feeType,
    double? customAmount,
    DiscountType? discountType,
    double? discountValue,
    String? notes,
    DateTime? createdAt,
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
      createdAt: createdAt,
    );
    return result.fold(
      onSuccess: (_) async {
        await loadAll(showLoading: false);
        return null;
      },
      onFailure: (f) async => f.message,
    );
  }

  @override
  Future<void> close() async {
    await _familiesSub?.cancel();
    await _plansSub?.cancel();
    return super.close();
  }
}
