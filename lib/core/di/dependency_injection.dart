import 'package:get/get.dart';

import '../../features/home/data/datasources/doctor_local_datasource.dart';
import '../../features/home/data/datasources/specialty_local_datasource.dart';
import '../../features/home/data/repositories/doctor_repository_impl.dart';
import '../../features/home/data/repositories/specialty_repository_impl.dart';
import '../../features/home/domain/repositories/doctor_repository.dart';
import '../../features/home/domain/repositories/specialty_repository.dart';
import '../../features/home/domain/usecases/get_online_doctors_usecase.dart';
import '../../features/home/domain/usecases/get_specialties_usecase.dart';
import '../../features/home/presentation/cubit/home_cubit.dart';

/// Dependency Injection setup using GetX
///
/// This class manages all dependencies in the application.
/// Add your repositories, services, and other dependencies here.
class DependencyInjection {
  static void init() {
    _registerDataSources();
    _registerRepositories();
    _registerUseCases();
    _registerCubits();
  }

  static void _registerDataSources() {
    // Register data sources
    Get.lazyPut<SpecialtyLocalDataSource>(
      () => SpecialtyLocalDataSource(),
      fenix: true,
    );
    Get.lazyPut<DoctorLocalDataSource>(
      () => DoctorLocalDataSource(),
      fenix: true,
    );
  }

  static void _registerRepositories() {
    // Register repositories
    Get.lazyPut<SpecialtyRepository>(
      () => SpecialtyRepositoryImpl(Get.find<SpecialtyLocalDataSource>()),
      fenix: true,
    );
    Get.lazyPut<DoctorRepository>(
      () => DoctorRepositoryImpl(Get.find<DoctorLocalDataSource>()),
      fenix: true,
    );
  }

  static void _registerUseCases() {
    // Register use cases
    Get.lazyPut<GetSpecialtiesUseCase>(
      () => GetSpecialtiesUseCase(Get.find<SpecialtyRepository>()),
      fenix: true,
    );
    Get.lazyPut<GetOnlineDoctorsUseCase>(
      () => GetOnlineDoctorsUseCase(Get.find<DoctorRepository>()),
      fenix: true,
    );
  }

  static void _registerCubits() {
    // Register cubits
    Get.lazyPut<HomeCubit>(
      () => HomeCubit(
        getSpecialtiesUseCase: Get.find<GetSpecialtiesUseCase>(),
        getOnlineDoctorsUseCase: Get.find<GetOnlineDoctorsUseCase>(),
      ),
      fenix: true,
    );
  }
}
