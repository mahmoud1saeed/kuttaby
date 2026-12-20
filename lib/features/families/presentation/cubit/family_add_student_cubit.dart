import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../payment_plans/domain/usecases/get_payment_plans_usecase.dart';
import '../../../schedules/domain/usecases/get_schedules_usecase.dart';
import '../../../students/domain/entities/student_enums.dart';
import '../../../students/domain/entities/student_filter.dart';
import '../../../students/domain/usecases/create_student_usecase.dart';
import '../../../students/domain/usecases/get_students_usecase.dart';
import '../../domain/usecases/assign_student_to_family_usecase.dart';
import '../../domain/usecases/get_families_usecase.dart';
import 'family_add_student_state.dart';

class FamilyAddStudentCubit extends Cubit<FamilyAddStudentState> {
  FamilyAddStudentCubit({
    required this._getStudents,
    required this._getSchedules,
    required this._getFamilies,
    required this._getPlans,
    required this._assignStudent,
    required this._createStudent,
  }) : super(const FamilyAddStudentState());

  final GetStudentsUseCase _getStudents;
  final GetSchedulesUseCase _getSchedules;
  final GetFamiliesUseCase _getFamilies;
  final GetPaymentPlansUseCase _getPlans;
  final AssignStudentToFamilyUseCase _assignStudent;
  final CreateStudentUseCase _createStudent;

  Future<void> loadOptions() async {
    emit(state.copyWith(loading: true, clearError: true));
    final studentsRes = await _getStudents(const StudentFilter(isActive: true));
    final schedulesRes = await _getSchedules();
    final familiesRes = await _getFamilies();
    final plansRes = await _getPlans(activeOnly: true);
    if (isClosed) return;

    final unlinked = (studentsRes.dataOrNull ?? const [])
        .where((s) => s.familyId == null)
        .toList();
    final activeSchedules = (schedulesRes.dataOrNull ?? const [])
        .where((s) => s.isActive)
        .toList();

    emit(
      state.copyWith(
        loading: false,
        unlinkedStudents: unlinked,
        schedules: activeSchedules,
        families: familiesRes.dataOrNull ?? const [],
        plans: plansRes.dataOrNull ?? const [],
        errorMessage: studentsRes.failureOrNull?.message,
      ),
    );
  }

  Future<String?> linkStudent({
    required int studentId,
    required int familyId,
  }) async {
    final result = await _assignStudent(
      studentId: studentId,
      familyId: familyId,
    );
    return result.fold(
      onSuccess: (_) async => null,
      onFailure: (f) async => f.message,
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
      onSuccess: (_) async => null,
      onFailure: (f) async => f.message,
    );
  }
}
