import '../entities/doctor_entity.dart';
import '../repositories/doctor_repository.dart';

/// Use case for getting doctors by specialty
class GetDoctorsBySpecialtyUseCase {
  final DoctorRepository _repository;

  GetDoctorsBySpecialtyUseCase(this._repository);

  Future<List<DoctorEntity>> call(String specialtyId) async {
    return await _repository.getDoctorsBySpecialty(specialtyId);
  }
}
