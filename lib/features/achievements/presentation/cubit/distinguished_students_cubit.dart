import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/achievement_type.dart';
import '../../domain/entities/riwayah_presets.dart';
import '../../domain/entities/student_achievement.dart';
import '../../domain/usecases/get_all_achievements_usecase.dart';
import '../../domain/usecases/get_distinguished_students_usecase.dart';
import 'distinguished_students_state.dart';

class DistinguishedStudentsCubit extends Cubit<DistinguishedStudentsState> {
  DistinguishedStudentsCubit({
    required this._getDistinguishedStudents,
    required this._getAllAchievements,
  }) : super(const DistinguishedStudentsState());

  final GetDistinguishedStudentsUseCase _getDistinguishedStudents;
  final GetAllAchievementsUseCase _getAllAchievements;

  Future<void> load() async {
    emit(
      state.copyWith(
        status: DistinguishedStudentsStatus.loading,
        clearError: true,
      ),
    );
    final allRes = await _getAllAchievements();
    final riwayahs = _extractRiwayahs(allRes.dataOrNull ?? const []);
    final result = await _getDistinguishedStudents(
      type: state.selectedType,
      riwayah: state.selectedRiwayah,
    );
    result.fold(
      onSuccess: (students) => emit(
        state.copyWith(
          status: DistinguishedStudentsStatus.loaded,
          students: students,
          availableRiwayahs: riwayahs,
        ),
      ),
      onFailure: (failure) => emit(
        state.copyWith(
          status: DistinguishedStudentsStatus.error,
          availableRiwayahs: riwayahs,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  Future<void> selectType(AchievementType? type) async {
    final next = type == null
        ? state.copyWith(clearType: true)
        : state.copyWith(selectedType: type);
    emit(next);
    await _reloadFiltered();
  }

  Future<void> selectRiwayah(String? riwayah) async {
    final trimmed = riwayah?.trim();
    final next = (trimmed == null || trimmed.isEmpty)
        ? state.copyWith(clearRiwayah: true)
        : state.copyWith(selectedRiwayah: trimmed);
    emit(next);
    await _reloadFiltered();
  }

  Future<void> _reloadFiltered() async {
    emit(
      state.copyWith(
        status: DistinguishedStudentsStatus.loading,
        clearError: true,
      ),
    );
    final result = await _getDistinguishedStudents(
      type: state.selectedType,
      riwayah: state.selectedRiwayah,
    );
    result.fold(
      onSuccess: (students) => emit(
        state.copyWith(
          status: DistinguishedStudentsStatus.loaded,
          students: students,
        ),
      ),
      onFailure: (failure) => emit(
        state.copyWith(
          status: DistinguishedStudentsStatus.error,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  List<String> _extractRiwayahs(List<StudentAchievement> achievements) {
    final ordered = <String>{...RiwayahPresets.all};
    for (final item in achievements) {
      final riwayah = item.riwayah?.trim();
      if (riwayah != null && riwayah.isNotEmpty) {
        ordered.add(riwayah);
      }
    }
    return ordered.toList();
  }
}
