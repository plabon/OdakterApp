import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../../core/localization/app_localizations.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/app_logo.dart';
import '../widgets/online_doctors_grid.dart';
import '../widgets/primary_button.dart';
import '../widgets/specialty_dropdown.dart';
import '../widgets/specialty_list.dart';

/// Home Page
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Get.find<HomeCubit>()..loadData(),
      child: const HomePageView(),
    );
  }
}

class HomePageView extends StatelessWidget {
  const HomePageView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            return switch (state) {
              HomeInitial() ||
              HomeLoading() => const Center(child: CircularProgressIndicator()),
              HomeError(message: final message) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(message),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => context.read<HomeCubit>().loadData(),
                      child: Text(l10n.retry),
                    ),
                  ],
                ),
              ),
              HomeLoaded(
                specialties: final specialties,
                onlineDoctors: final onlineDoctors,
                selectedSpecialty: final selectedSpecialty,
              ) =>
                SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // App Logo
                      const AppLogo(size: 40),
                      const SizedBox(height: 24),

                      // Title
                      Text(
                        l10n.whichSpecialist,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 16),

                      // Specialty Dropdown
                      SpecialtyDropdown(
                        specialties: specialties,
                        selectedSpecialty: selectedSpecialty,
                        onChanged: (specialty) {
                          context.read<HomeCubit>().selectSpecialty(specialty);
                        },
                      ),
                      const SizedBox(height: 16),

                      // Specialty List
                      SpecialtyList(
                        specialties: specialties,
                        selectedSpecialty: selectedSpecialty,
                        onTap: (specialty) {
                          context.read<HomeCubit>().selectSpecialty(specialty);
                        },
                      ),
                      const SizedBox(height: 24),

                      // See Doctor Now Button
                      PrimaryButton(
                        text: l10n.seeDoctorNow,
                        onPressed: selectedSpecialty != null
                            ? () {
                                // Navigate to doctor list or consultation
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Selected: ${selectedSpecialty.getName(Localizations.localeOf(context).languageCode)}',
                                    ),
                                  ),
                                );
                              }
                            : null,
                      ),
                      const SizedBox(height: 32),

                      // Currently seeing patients section
                      Text(
                        l10n.currentlySeeingPatients,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 16),

                      // Online Doctors Grid
                      OnlineDoctorsGrid(
                        doctors: onlineDoctors,
                        maxVisible: 5,
                        onSeeMore: () {
                          // Navigate to all doctors
                        },
                      ),
                    ],
                  ),
                ),
            };
          },
        ),
      ),
    );
  }
}
