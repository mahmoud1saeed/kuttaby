import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/payment_plan.dart';
import '../../domain/usecases/create_payment_plan_usecase.dart';
import '../../domain/usecases/delete_payment_plan_usecase.dart';
import '../../domain/usecases/get_payment_plans_usecase.dart';
import '../../domain/usecases/toggle_payment_plan_active_usecase.dart';
import '../../domain/usecases/update_payment_plan_usecase.dart';
import '../../domain/usecases/watch_payment_plans_changes_usecase.dart';
import 'payment_plans_state.dart';

class PaymentPlansCubit extends Cubit<PaymentPlansState> {
  PaymentPlansCubit({
    required this._getPlans,
    required this._createPlan,
    required this._updatePlan,
    required this._togglePlanActive,
    required this._deletePlan,
    this._watchChanges,
  }) : super(const PaymentPlansState()) {
    _changesSub = _watchChanges?.call().listen((_) {
      if (!isClosed) unawaited(loadPlans(showLoading: false));
    });
  }

  final GetPaymentPlansUseCase _getPlans;
  final CreatePaymentPlanUseCase _createPlan;
  final UpdatePaymentPlanUseCase _updatePlan;
  final TogglePaymentPlanActiveUseCase _togglePlanActive;
  final DeletePaymentPlanUseCase _deletePlan;
  final WatchPaymentPlansChangesUseCase? _watchChanges;
  StreamSubscription<void>? _changesSub;

  Future<void> loadPlans({bool showLoading = true}) async {
    if (showLoading) {
      emit(
        state.copyWith(status: PaymentPlansStatus.loading, clearError: true),
      );
    }
    final result = await _getPlans();
    if (isClosed) return;
    result.fold(
      onSuccess: (items) =>
          emit(state.copyWith(status: PaymentPlansStatus.loaded, plans: items)),
      onFailure: (failure) => emit(
        state.copyWith(
          status: PaymentPlansStatus.error,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  Future<String?> createPlan({
    required String name,
    required double defaultAmount,
    int? daysPerWeek,
    String? description,
  }) async {
    final result = await _createPlan(
      name: name,
      defaultAmount: defaultAmount,
      daysPerWeek: daysPerWeek,
      description: description,
    );
    return result.fold(
      onSuccess: (_) async {
        await loadPlans(showLoading: false);
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  Future<String?> updatePlan(PaymentPlan plan) async {
    final result = await _updatePlan(plan);
    return result.fold(
      onSuccess: (_) async {
        await loadPlans(showLoading: false);
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  Future<String?> toggleActive(PaymentPlan plan) async {
    final result = await _togglePlanActive(
      id: plan.id,
      isActive: !plan.isActive,
    );
    return result.fold(
      onSuccess: (_) async {
        await loadPlans(showLoading: false);
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  Future<String?> deletePlan(int id) async {
    final result = await _deletePlan(id);
    return result.fold(
      onSuccess: (_) async {
        await loadPlans(showLoading: false);
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  @override
  Future<void> close() async {
    await _changesSub?.cancel();
    return super.close();
  }
}
