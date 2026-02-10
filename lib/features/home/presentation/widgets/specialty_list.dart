import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/specialty_entity.dart';

/// List of specialty items
class SpecialtyList extends StatelessWidget {
  final List<SpecialtyEntity> specialties;
  final SpecialtyEntity? selectedSpecialty;
  final ValueChanged<SpecialtyEntity> onTap;

  const SpecialtyList({
    super.key,
    required this.specialties,
    this.selectedSpecialty,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final languageCode = Localizations.localeOf(context).languageCode;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderLight),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: specialties.asMap().entries.map((entry) {
          final index = entry.key;
          final specialty = entry.value;
          final isSelected = selectedSpecialty?.id == specialty.id;
          final isFirst = index == 0;
          final isLast = index == specialties.length - 1;

          return Column(
            children: [
              InkWell(
                onTap: () => onTap(specialty),
                borderRadius: BorderRadius.vertical(
                  top: isFirst ? const Radius.circular(12) : Radius.zero,
                  bottom: isLast ? const Radius.circular(12) : Radius.zero,
                ),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary.withValues(alpha: 0.1)
                        : Colors.transparent,
                    borderRadius: BorderRadius.vertical(
                      top: isFirst ? const Radius.circular(12) : Radius.zero,
                      bottom: isLast ? const Radius.circular(12) : Radius.zero,
                    ),
                  ),
                  child: Text(
                    specialty.getName(languageCode),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: isSelected
                          ? AppColors.primary
                          : Theme.of(context).textTheme.bodyLarge?.color,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ),
              if (!isLast)
                const Divider(
                  height: 1,
                  thickness: 1,
                  color: AppColors.dividerLight,
                ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
