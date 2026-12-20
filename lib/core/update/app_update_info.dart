import 'package:equatable/equatable.dart';

class AppUpdateInfo extends Equatable {
  const AppUpdateInfo({
    required this.version,
    required this.downloadUrl,
    required this.releaseNotes,
  });

  final String version;
  final String downloadUrl;
  final String releaseNotes;

  @override
  List<Object?> get props => [version, downloadUrl, releaseNotes];
}
