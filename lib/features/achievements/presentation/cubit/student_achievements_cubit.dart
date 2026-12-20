import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/achievement_type.dart';
import '../../domain/entities/student_achievement.dart';
import '../../domain/usecases/add_achievement_usecase.dart';
import '../../domain/usecases/delete_achievement_usecase.dart';
import '../../domain/usecases/get_student_achievements_usecase.dart';
import '../../domain/usecases/update_achievement_usecase.dart';
import 'student_achievements_state.dart';

class StudentAchievementsCubit extends Cubit<StudentAchievementsState> {
  StudentAchievementsCubit({
    required this._getStudentAchievements,
    required this._addAchievement,
    required this._updateAchievement,
    required this._deleteAchievement,
  }) : super(const StudentAchievementsState());

  final GetStudentAchievementsUseCase _getStudentAchievements;
  final AddAchievementUseCase _addAchievement;
  final UpdateAchievementUseCase _updateAchievement;
  final DeleteAchievementUseCase _deleteAchievement;

  Future<void> loadAchievements(int studentId) async {
    emit(
      state.copyWith(
        status: StudentAchievementsStatus.loading,
        clearError: true,
      ),
    );
    final result = await _getStudentAchievements(studentId);
    result.fold(
      onSuccess: (items) => emit(
        state.copyWith(
          status: StudentAchievementsStatus.loaded,
          achievements: items,
        ),
      ),
      onFailure: (failure) => emit(
        state.copyWith(
          status: StudentAchievementsStatus.error,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  Future<String?> addAchievement({
    required int studentId,
    required AchievementType type,
    required String achievedDate,
    String? riwayah,
    String? notes,
  }) async {
    final result = await _addAchievement(
      studentId: studentId,
      type: type,
      achievedDate: achievedDate,
      riwayah: riwayah,
      notes: notes,
    );
    return result.fold(
      onSuccess: (_) async {
        await loadAchievements(studentId);
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  Future<String?> updateAchievement(StudentAchievement achievement) async {
    final result = await _updateAchievement(achievement);
    return result.fold(
      onSuccess: (_) async {
        await loadAchievements(achievement.studentId);
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  Future<String?> deleteAchievement({
    required int studentId,
    required int achievementId,
  }) async {
    final result = await _deleteAchievement(achievementId);
    return result.fold(
      onSuccess: (_) async {
        await loadAchievements(studentId);
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }
}
