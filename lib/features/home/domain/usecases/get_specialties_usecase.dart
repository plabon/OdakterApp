import '../entities/specialty_entity.dart';
import '../repositories/specialty_repository.dart';

/// Use case for getting all specialties
class GetSpecialtiesUseCase {
  final SpecialtyRepository _repository;

  GetSpecialtiesUseCase(this._repository);

  Future<List<SpecialtyEntity>> call() async {
    return await _repository.getSpecialties();
  }
}
