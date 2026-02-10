import '../../domain/entities/doctor_entity.dart';
import '../../domain/entities/specialty_entity.dart';

/// State for the Home page
sealed class HomeState {
  const HomeState();
}

/// Initial state
class HomeInitial extends HomeState {
  const HomeInitial();
}

/// Loading state
class HomeLoading extends HomeState {
  const HomeLoading();
}

/// Loaded state with data
class HomeLoaded extends HomeState {
  final List<SpecialtyEntity> specialties;
  final List<DoctorEntity> onlineDoctors;
  final SpecialtyEntity? selectedSpecialty;

  const HomeLoaded({
    required this.specialties,
    required this.onlineDoctors,
    this.selectedSpecialty,
  });

  HomeLoaded copyWith({
    List<SpecialtyEntity>? specialties,
    List<DoctorEntity>? onlineDoctors,
    SpecialtyEntity? selectedSpecialty,
    bool clearSelectedSpecialty = false,
  }) {
    return HomeLoaded(
      specialties: specialties ?? this.specialties,
      onlineDoctors: onlineDoctors ?? this.onlineDoctors,
      selectedSpecialty: clearSelectedSpecialty
          ? null
          : (selectedSpecialty ?? this.selectedSpecialty),
    );
  }
}

/// Error state
class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);
}
