import '../entities/specialty_entity.dart';

/// Abstract repository for specialties
abstract class SpecialtyRepository {
  /// Get all specialties
  Future<List<SpecialtyEntity>> getSpecialties();

  /// Get specialty by ID
  Future<SpecialtyEntity?> getSpecialtyById(String id);
}
