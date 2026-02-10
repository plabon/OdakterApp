import '../../domain/entities/specialty_entity.dart';
import '../../domain/repositories/specialty_repository.dart';
import '../datasources/specialty_local_datasource.dart';

/// Implementation of SpecialtyRepository
class SpecialtyRepositoryImpl implements SpecialtyRepository {
  final SpecialtyLocalDataSource _localDataSource;

  SpecialtyRepositoryImpl(this._localDataSource);

  @override
  Future<List<SpecialtyEntity>> getSpecialties() async {
    final models = await _localDataSource.getSpecialties();
    return models
        .map(
          (model) => SpecialtyEntity(
            id: model.id,
            nameEn: model.nameEn,
            nameBn: model.nameBn,
            icon: model.icon,
          ),
        )
        .toList();
  }

  @override
  Future<SpecialtyEntity?> getSpecialtyById(String id) async {
    final model = await _localDataSource.getSpecialtyById(id);
    if (model == null) return null;
    return SpecialtyEntity(
      id: model.id,
      nameEn: model.nameEn,
      nameBn: model.nameBn,
      icon: model.icon,
    );
  }
}
