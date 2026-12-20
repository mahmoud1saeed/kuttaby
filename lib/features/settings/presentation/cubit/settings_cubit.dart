import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/whatsapp_templates.dart';
import '../../domain/usecases/get_app_settings_usecase.dart';
import '../../domain/usecases/update_absence_threshold_usecase.dart';
import '../../domain/usecases/update_evaluation_levels_usecase.dart';
import '../../domain/usecases/update_kuttab_name_usecase.dart';
import '../../domain/usecases/update_whatsapp_templates_usecase.dart';
import 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit({
    required this._getSettings,
    required this._updateKuttabName,
    required this._updateWhatsappTemplates,
    required this._updateEvaluationLevels,
    required this._updateAbsenceThreshold,
  }) : super(const SettingsState());

  final GetAppSettingsUseCase _getSettings;
  final UpdateKuttabNameUseCase _updateKuttabName;
  final UpdateWhatsappTemplatesUseCase _updateWhatsappTemplates;
  final UpdateEvaluationLevelsUseCase _updateEvaluationLevels;
  final UpdateAbsenceThresholdUseCase _updateAbsenceThreshold;

  Future<void> loadSettings() async {
    emit(state.copyWith(status: SettingsStatus.loading, clearError: true));
    final result = await _getSettings();
    result.fold(
      onSuccess: (settings) => emit(
        state.copyWith(status: SettingsStatus.loaded, settings: settings),
      ),
      onFailure: (failure) => emit(
        state.copyWith(
          status: SettingsStatus.error,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  Future<String?> updateKuttabName(String name) async {
    final result = await _updateKuttabName(name);
    return result.fold(
      onSuccess: (settings) {
        emit(state.copyWith(status: SettingsStatus.loaded, settings: settings));
        return null;
      },
      onFailure: (failure) => failure.message,
    );
  }

  Future<String?> updateWhatsappTemplates(WhatsAppTemplates templates) async {
    final result = await _updateWhatsappTemplates(templates);
    return result.fold(
      onSuccess: (settings) {
        emit(state.copyWith(status: SettingsStatus.loaded, settings: settings));
        return null;
      },
      onFailure: (failure) => failure.message,
    );
  }

  Future<String?> updateEvaluationLevels(List<String> levels) async {
    final result = await _updateEvaluationLevels(levels);
    return result.fold(
      onSuccess: (settings) {
        emit(state.copyWith(status: SettingsStatus.loaded, settings: settings));
        return null;
      },
      onFailure: (failure) => failure.message,
    );
  }

  Future<String?> updateAbsenceAlertThreshold(int threshold) async {
    final result = await _updateAbsenceThreshold(threshold);
    return result.fold(
      onSuccess: (settings) {
        emit(state.copyWith(status: SettingsStatus.loaded, settings: settings));
        return null;
      },
      onFailure: (failure) => failure.message,
    );
  }
}
