import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/specialty_entity.dart';
import '../../domain/usecases/get_online_doctors_usecase.dart';
import '../../domain/usecases/get_specialties_usecase.dart';
import 'home_state.dart';

/// Cubit for managing Home page state
class HomeCubit extends Cubit<HomeState> {
  final GetSpecialtiesUseCase _getSpecialtiesUseCase;
  final GetOnlineDoctorsUseCase _getOnlineDoctorsUseCase;

  HomeCubit({
    required GetSpecialtiesUseCase getSpecialtiesUseCase,
    required GetOnlineDoctorsUseCase getOnlineDoctorsUseCase,
  }) : _getSpecialtiesUseCase = getSpecialtiesUseCase,
       _getOnlineDoctorsUseCase = getOnlineDoctorsUseCase,
       super(const HomeInitial());

  /// Load initial data
  Future<void> loadData() async {
    emit(const HomeLoading());

    try {
      final specialties = await _getSpecialtiesUseCase();
      final onlineDoctors = await _getOnlineDoctorsUseCase();

      emit(HomeLoaded(specialties: specialties, onlineDoctors: onlineDoctors));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  /// Select a specialty
  void selectSpecialty(SpecialtyEntity? specialty) {
    final currentState = state;
    if (currentState is HomeLoaded) {
      emit(
        currentState.copyWith(
          selectedSpecialty: specialty,
          clearSelectedSpecialty: specialty == null,
        ),
      );
    }
  }

  /// Clear selected specialty
  void clearSelection() {
    final currentState = state;
    if (currentState is HomeLoaded) {
      emit(currentState.copyWith(clearSelectedSpecialty: true));
    }
  }
}
