import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/result.dart';
import '../../../students/domain/entities/student_enums.dart';
import '../../domain/entities/family.dart';
import '../../domain/usecases/assign_student_to_family_usecase.dart';
import '../../domain/usecases/create_family_usecase.dart';
import '../../domain/usecases/delete_family_usecase.dart';
import '../../domain/usecases/get_families_usecase.dart';
import '../../domain/usecases/get_family_by_id_usecase.dart';
import '../../domain/usecases/merge_families_usecase.dart';
import '../../domain/usecases/update_family_usecase.dart';
import '../../domain/usecases/watch_families_changes_usecase.dart';
import 'families_state.dart';

class FamiliesCubit extends Cubit<FamiliesState> {
  FamiliesCubit({
    required this._getFamilies,
    required this._getFamilyById,
    required this._createFamily,
    required this._updateFamily,
    required this._assignStudent,
    required this._mergeFamilies,
    this._deleteFamily,
    this._watchChanges,
  }) : super(const FamiliesState()) {
    _changesSub = _watchChanges?.call().listen((_) => _onDbChange());
  }

  final GetFamiliesUseCase _getFamilies;
  final GetFamilyByIdUseCase _getFamilyById;
  final CreateFamilyUseCase _createFamily;
  final UpdateFamilyUseCase _updateFamily;
  final AssignStudentToFamilyUseCase _assignStudent;
  final MergeFamiliesUseCase _mergeFamilies;
  final DeleteFamilyUseCase? _deleteFamily;
  final WatchFamiliesChangesUseCase? _watchChanges;
  StreamSubscription<void>? _changesSub;
  bool _isDeleting = false;

  void _onDbChange() {
    if (isClosed || _isDeleting) return;
    unawaited(loadFamilies(showLoading: false));
    final id = state.selectedFamily?.family.id;
    if (id != null) unawaited(loadFamilyDetail(id, showLoading: false));
  }

  Future<void> _load<T>(
    bool showLoading,
    Future<Result<T>> Function() fetch,
    FamiliesState Function(T data) map,
  ) async {
    if (showLoading) {
      emit(state.copyWith(status: FamiliesStatus.loading, clearError: true));
    }
    final res = await fetch();
    if (isClosed || _isDeleting) return;
    res.fold(
      onSuccess: (d) => emit(map(d)),
      onFailure: (f) => emit(
        state.copyWith(status: FamiliesStatus.error, errorMessage: f.message),
      ),
    );
  }

  Future<void> loadFamilies({bool showLoading = true}) => _load(
    showLoading,
    _getFamilies.call,
    (items) => state.copyWith(status: FamiliesStatus.loaded, families: items),
  );

  Future<void> loadFamilyDetail(int familyId, {bool showLoading = true}) =>
      _load(
        showLoading,
        () => _getFamilyById(familyId),
        (item) =>
            state.copyWith(status: FamiliesStatus.loaded, selectedFamily: item),
      );

  Future<String?> _run(Future<Result<Object?>> action, [int? detailId]) async {
    final res = await action;
    return res.fold(
      onSuccess: (_) async {
        await loadFamilies(showLoading: false);
        if (detailId != null) {
          await loadFamilyDetail(detailId, showLoading: false);
        }
        return null;
      },
      onFailure: (f) async => f.message,
    );
  }

  Future<String?> createFamily({
    required String parentName,
    required String parentPhone,
    String? alternativePhone,
    String? relationship,
    DiscountType? discountType,
    double? discountValue,
    String? notes,
  }) => _run(
    _createFamily(
      parentName: parentName,
      parentPhone: parentPhone,
      alternativePhone: alternativePhone,
      relationship: relationship,
      discountType: discountType,
      discountValue: discountValue,
      notes: notes,
    ),
  );

  Future<String?> updateFamily(Family family) => _run(
    _updateFamily(family),
    state.selectedFamily?.family.id == family.id ? family.id : null,
  );

  Future<String?> unlinkStudent({
    required int studentId,
    required int familyId,
  }) => _run(_assignStudent(studentId: studentId, familyId: null), familyId);

  Future<String?> deleteFamily(int familyId) async {
    final uc = _deleteFamily;
    if (uc == null) return 'تعذر حذف العائلة';
    _isDeleting = true;
    final res = await uc(familyId);
    if (!res.isSuccess) {
      _isDeleting = false;
      return res.failureOrNull?.message;
    }
    if (!isClosed) emit(state.copyWith(clearSelectedFamily: true));
    _isDeleting = false;
    await loadFamilies(showLoading: false);
    return null;
  }

  Future<String?> mergeFamilies({
    required int sourceFamilyId,
    required int targetFamilyId,
  }) => _run(
    _mergeFamilies(
      sourceFamilyId: sourceFamilyId,
      targetFamilyId: targetFamilyId,
    ),
  );

  @override
  Future<void> close() async {
    await _changesSub?.cancel();
    return super.close();
  }
}
