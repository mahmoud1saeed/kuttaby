import '../repositories/families_repository.dart';

class WatchFamiliesChangesUseCase {
  const WatchFamiliesChangesUseCase(this._repository);

  final FamiliesRepository _repository;

  Stream<void> call() => _repository.watchFamiliesChanged();
}
