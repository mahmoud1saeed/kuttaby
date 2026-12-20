import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../families/domain/usecases/get_families_usecase.dart';
import '../../../payment_plans/domain/usecases/get_payment_plans_usecase.dart';
import '../../../schedules/domain/usecases/get_schedules_usecase.dart';
import '../../domain/entities/student.dart';
import '../../domain/usecases/archive_student_usecase.dart';
import '../../domain/usecases/delete_student_usecase.dart';
import '../../domain/usecases/get_student_profile_usecase.dart';
import '../../domain/usecases/restore_student_usecase.dart';
import '../../domain/usecases/transfer_student_schedule_usecase.dart';
import '../../domain/usecases/update_student_usecase.dart';
import 'student_profile_state.dart';

class StudentProfileCubit extends Cubit<StudentProfileState> {
  StudentProfileCubit({
    required this._getProfile,
    required this._updateStudent,
    required this._transferSchedule,
    required this._archiveStudent,
    required this._restoreStudent,
    required this._deleteStudent,
    required this._getSchedules,
    required this._getFamilies,
    required this._getPlans,
  }) : super(const StudentProfileState());

  final GetStudentProfileUseCase _getProfile;
  final UpdateStudentUseCase _updateStudent;
  final TransferStudentScheduleUseCase _transferSchedule;
  final ArchiveStudentUseCase _archiveStudent;
  final RestoreStudentUseCase _restoreStudent;
  final DeleteStudentUseCase _deleteStudent;
  final GetSchedulesUseCase _getSchedules;
  final GetFamiliesUseCase _getFamilies;
  final GetPaymentPlansUseCase _getPlans;

  Future<void> loadProfile(int studentId) async {
    emit(
      state.copyWith(status: StudentProfileStatus.loading, clearError: true),
    );
    final schedulesRes = await _getSchedules();
    final familiesRes = await _getFamilies();
    final plansRes = await _getPlans();
    final profileRes = await _getProfile(studentId);
    final schedules = schedulesRes.dataOrNull ?? state.schedules;
    final families = familiesRes.dataOrNull ?? state.families;
    final plans = plansRes.dataOrNull ?? state.plans;

    profileRes.fold(
      onSuccess: (profile) => emit(
        state.copyWith(
          status: StudentProfileStatus.loaded,
          profile: profile,
          schedules: schedules,
          families: families,
          plans: plans,
        ),
      ),
      onFailure: (failure) => emit(
        state.copyWith(
          status: StudentProfileStatus.error,
          schedules: schedules,
          families: families,
          plans: plans,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  Future<String?> updateStudent(Student student) async {
    final result = await _updateStudent(student);
    return result.fold(
      onSuccess: (_) async {
        await loadProfile(student.id);
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  Future<String?> transferSchedule({
    required int studentId,
    required int? newScheduleId,
  }) async {
    final result = await _transferSchedule(
      studentId: studentId,
      newScheduleId: newScheduleId,
    );
    return result.fold(
      onSuccess: (_) async {
        await loadProfile(studentId);
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  Future<String?> toggleArchive(Student student) async {
    final result = student.isActive
        ? await _archiveStudent(student.id)
        : await _restoreStudent(student.id);
    return result.fold(
      onSuccess: (_) async {
        await loadProfile(student.id);
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  Future<String?> deleteStudent(int studentId) async {
    final result = await _deleteStudent(studentId);
    return result.fold(
      onSuccess: (_) => null,
      onFailure: (failure) => failure.message,
    );
  }
}
