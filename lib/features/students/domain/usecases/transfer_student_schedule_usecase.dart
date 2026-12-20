import '../../../../core/errors/result.dart';
import '../repositories/students_repository.dart';

class TransferStudentScheduleUseCase {
  const TransferStudentScheduleUseCase(this._repository);

  final StudentsRepository _repository;

  Future<Result<void>> call({
    required int studentId,
    required int? newScheduleId,
  }) {
    return _repository.transferStudentSchedule(
      studentId: studentId,
      newScheduleId: newScheduleId,
    );
  }
}
