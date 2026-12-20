import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../settings/domain/entities/app_settings.dart';
import '../../../settings/domain/usecases/get_app_settings_usecase.dart';
import '../../domain/usecases/add_student_progress_usecase.dart';
import '../../domain/usecases/get_student_progress_usecase.dart';
import 'student_progress_state.dart';

class StudentProgressCubit extends Cubit<StudentProgressState> {
  StudentProgressCubit({
    required this._getProgress,
    required this._addProgress,
    required this._getSettings,
  }) : super(const StudentProgressState());

  final GetStudentProgressUseCase _getProgress;
  final AddStudentProgressUseCase _addProgress;
  final GetAppSettingsUseCase _getSettings;

  Future<void> loadProgress(int studentId) async {
    emit(
      state.copyWith(status: StudentProgressStatus.loading, clearError: true),
    );
    final settingsRes = await _getSettings();
    final levels =
        settingsRes.dataOrNull?.evaluationLevels ??
        AppSettings.defaultEvaluationLevels;
    final result = await _getProgress(studentId);
    result.fold(
      onSuccess: (entries) => emit(
        state.copyWith(
          status: StudentProgressStatus.loaded,
          entries: entries,
          evaluationLevels: levels,
        ),
      ),
      onFailure: (failure) => emit(
        state.copyWith(
          status: StudentProgressStatus.error,
          evaluationLevels: levels,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  Future<String?> addProgress({
    required int studentId,
    required String date,
    String? memorizationLevel,
    String? tajweedLevel,
    String? readingLevel,
    String? behaviorLevel,
    String? strengths,
    String? improvementAreas,
    String? notes,
  }) async {
    final result = await _addProgress(
      studentId: studentId,
      date: date,
      memorizationLevel: memorizationLevel,
      tajweedLevel: tajweedLevel,
      readingLevel: readingLevel,
      behaviorLevel: behaviorLevel,
      strengths: strengths,
      improvementAreas: improvementAreas,
      notes: notes,
    );
    return result.fold(
      onSuccess: (_) async {
        await loadProgress(studentId);
        return null;
      },
      onFailure: (failure) => failure.message,
    );
  }
}
