import 'package:equatable/equatable.dart';

class BackupEntry extends Equatable {
  const BackupEntry({
    required this.id,
    required this.name,
    required this.createdAt,
    this.sizeBytes,
  });

  final String id;
  final String name;
  final DateTime createdAt;
  final int? sizeBytes;

  @override
  List<Object?> get props => [id, name, createdAt, sizeBytes];
}
