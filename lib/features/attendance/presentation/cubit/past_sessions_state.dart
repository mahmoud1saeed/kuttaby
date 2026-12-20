import 'package:equatable/equatable.dart';

import '../../domain/entities/session_entity.dart';

enum PastSessionsStatus { initial, loading, loaded, error }

class PastSessionsState extends Equatable {
  const PastSessionsState({
    this.status = PastSessionsStatus.initial,
    this.sessions = const [],
    this.errorMessage,
  });

  final PastSessionsStatus status;
  final List<SessionEntity> sessions;
  final String? errorMessage;

  PastSessionsState copyWith({
    PastSessionsStatus? status,
    List<SessionEntity>? sessions,
    String? errorMessage,
    bool clearError = false,
  }) {
    return PastSessionsState(
      status: status ?? this.status,
      sessions: sessions ?? this.sessions,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, sessions, errorMessage];
}
