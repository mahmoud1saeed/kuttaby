import 'package:equatable/equatable.dart';

class AppSettings extends Equatable {
  const AppSettings({
    this.kuttabName = 'كُتّابي',
    this.absenceAlertThreshold = 3,
  });

  final String kuttabName;
  final int absenceAlertThreshold;

  AppSettings copyWith({String? kuttabName, int? absenceAlertThreshold}) {
    return AppSettings(
      kuttabName: kuttabName ?? this.kuttabName,
      absenceAlertThreshold:
          absenceAlertThreshold ?? this.absenceAlertThreshold,
    );
  }

  @override
  List<Object?> get props => [kuttabName, absenceAlertThreshold];
}
