import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/family.dart';
import '../../domain/usecases/assign_student_to_family_usecase.dart';
import '../../domain/usecases/create_family_usecase.dart';
import '../../domain/usecases/get_families_usecase.dart';
import '../../domain/usecases/get_family_by_id_usecase.dart';
import '../../domain/usecases/merge_families_usecase.dart';
import '../../domain/usecases/update_family_usecase.dart';
import 'families_state.dart';

class FamiliesCubit extends Cubit<FamiliesState> {
  FamiliesCubit({
    required this._getFamilies,
    required this._getFamilyById,
    required this._createFamily,
    required this._updateFamily,
    required this._assignStudent,
    required this._mergeFamilies,
  }) : super(const FamiliesState());

  final GetFamiliesUseCase _getFamilies;
  final GetFamilyByIdUseCase _getFamilyById;
  final CreateFamilyUseCase _createFamily;
  final UpdateFamilyUseCase _updateFamily;
  final AssignStudentToFamilyUseCase _assignStudent;
  final MergeFamiliesUseCase _mergeFamilies;

  Future<void> loadFamilies() async {
    emit(state.copyWith(status: FamiliesStatus.loading, clearError: true));
    final result = await _getFamilies();
    result.fold(
      onSuccess: (items) =>
          emit(state.copyWith(status: FamiliesStatus.loaded, families: items)),
      onFailure: (failure) => emit(
        state.copyWith(
          status: FamiliesStatus.error,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  Future<void> loadFamilyDetail(int familyId) async {
    emit(state.copyWith(status: FamiliesStatus.loading, clearError: true));
    final result = await _getFamilyById(familyId);
    result.fold(
      onSuccess: (item) => emit(
        state.copyWith(status: FamiliesStatus.loaded, selectedFamily: item),
      ),
      onFailure: (failure) => emit(
        state.copyWith(
          status: FamiliesStatus.error,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  Future<String?> createFamily({
    required String parentName,
    required String parentPhone,
    String? alternativePhone,
    String? relationship,
    String? notes,
  }) async {
    final result = await _createFamily(
      parentName: parentName,
      parentPhone: parentPhone,
      alternativePhone: alternativePhone,
      relationship: relationship,
      notes: notes,
    );
    return result.fold(
      onSuccess: (_) async {
        await loadFamilies();
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  Future<String?> updateFamily(Family family) async {
    final result = await _updateFamily(family);
    return result.fold(
      onSuccess: (_) async {
        await loadFamilies();
        if (state.selectedFamily?.family.id == family.id) {
          await loadFamilyDetail(family.id);
        }
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  Future<String?> unlinkStudent({
    required int studentId,
    required int familyId,
  }) async {
    final result = await _assignStudent(studentId: studentId, familyId: null);
    return result.fold(
      onSuccess: (_) async {
        await loadFamilyDetail(familyId);
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  Future<String?> mergeFamilies({
    required int sourceFamilyId,
    required int targetFamilyId,
  }) async {
    final result = await _mergeFamilies(
      sourceFamilyId: sourceFamilyId,
      targetFamilyId: targetFamilyId,
    );
    return result.fold(
      onSuccess: (_) async {
        await loadFamilies();
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }
}
