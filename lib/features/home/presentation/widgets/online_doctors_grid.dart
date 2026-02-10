import 'package:flutter/material.dart';

import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/doctor_entity.dart';

/// Grid of online doctors
class OnlineDoctorsGrid extends StatelessWidget {
  final List<DoctorEntity> doctors;
  final int maxVisible;
  final VoidCallback? onSeeMore;

  const OnlineDoctorsGrid({
    super.key,
    required this.doctors,
    this.maxVisible = 5,
    this.onSeeMore,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final visibleDoctors = doctors.take(maxVisible).toList();
    final hasMore = doctors.length > maxVisible;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemCount: hasMore ? visibleDoctors.length + 1 : visibleDoctors.length,
      itemBuilder: (context, index) {
        if (hasMore && index == visibleDoctors.length) {
          return _SeeMoreCard(onTap: onSeeMore, label: l10n.seeMore);
        }
        return _DoctorCard(doctor: visibleDoctors[index]);
      },
    );
  }
}

class _DoctorCard extends StatelessWidget {
  final DoctorEntity doctor;

  const _DoctorCard({required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Doctor image
            Image.network(
              doctor.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: AppColors.surfaceLight,
                  child: const Icon(
                    Icons.person,
                    size: 40,
                    color: AppColors.textHintLight,
                  ),
                );
              },
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  color: AppColors.surfaceLight,
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              },
            ),
            // Online indicator
            Positioned(
              bottom: 8,
              right: 8,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: doctor.isOnline ? AppColors.online : AppColors.offline,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SeeMoreCard extends StatelessWidget {
  final VoidCallback? onTap;
  final String label;

  const _SeeMoreCard({this.onTap, required this.label});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.borderLight),
          color: AppColors.surfaceLight,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.more_horiz,
              color: AppColors.textSecondaryLight,
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textSecondaryLight,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
