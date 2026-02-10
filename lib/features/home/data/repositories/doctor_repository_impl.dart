import '../../domain/entities/doctor_entity.dart';
import '../../domain/repositories/doctor_repository.dart';
import '../datasources/doctor_local_datasource.dart';

/// Implementation of DoctorRepository
class DoctorRepositoryImpl implements DoctorRepository {
  final DoctorLocalDataSource _localDataSource;

  DoctorRepositoryImpl(this._localDataSource);

  @override
  Future<List<DoctorEntity>> getDoctors() async {
    final models = await _localDataSource.getDoctors();
    return models.map(_mapToEntity).toList();
  }

  @override
  Future<List<DoctorEntity>> getOnlineDoctors() async {
    final models = await _localDataSource.getOnlineDoctors();
    return models.map(_mapToEntity).toList();
  }

  @override
  Future<List<DoctorEntity>> getDoctorsBySpecialty(String specialtyId) async {
    final models = await _localDataSource.getDoctorsBySpecialty(specialtyId);
    return models.map(_mapToEntity).toList();
  }

  @override
  Future<DoctorEntity?> getDoctorById(String id) async {
    final model = await _localDataSource.getDoctorById(id);
    if (model == null) return null;
    return _mapToEntity(model);
  }

  DoctorEntity _mapToEntity(model) {
    return DoctorEntity(
      id: model.id,
      nameEn: model.nameEn,
      nameBn: model.nameBn,
      specialtyId: model.specialtyId,
      imageUrl: model.imageUrl,
      isOnline: model.isOnline,
      experienceYears: model.experienceYears,
      rating: model.rating,
    );
  }
}
