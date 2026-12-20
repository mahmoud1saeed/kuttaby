import 'package:equatable/equatable.dart';

import '../../domain/entities/family_with_members.dart';

enum FamiliesStatus { initial, loading, loaded, error }

class FamiliesState extends Equatable {
  const FamiliesState({
    this.status = FamiliesStatus.initial,
    this.families = const [],
    this.selectedFamily,
    this.errorMessage,
  });

  final FamiliesStatus status;
  final List<FamilyWithMembers> families;
  final FamilyWithMembers? selectedFamily;
  final String? errorMessage;

  FamiliesState copyWith({
    FamiliesStatus? status,
    List<FamilyWithMembers>? families,
    FamilyWithMembers? selectedFamily,
    bool clearSelectedFamily = false,
    String? errorMessage,
    bool clearError = false,
  }) {
    return FamiliesState(
      status: status ?? this.status,
      families: families ?? this.families,
      selectedFamily: clearSelectedFamily
          ? null
          : (selectedFamily ?? this.selectedFamily),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, families, selectedFamily, errorMessage];
}
