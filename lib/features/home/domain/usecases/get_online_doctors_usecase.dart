import '../entities/doctor_entity.dart';
import '../repositories/doctor_repository.dart';

/// Use case for getting online doctors
class GetOnlineDoctorsUseCase {
  final DoctorRepository _repository;

  GetOnlineDoctorsUseCase(this._repository);

  Future<List<DoctorEntity>> call() async {
    return await _repository.getOnlineDoctors();
  }
}
