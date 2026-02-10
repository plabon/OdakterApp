import 'package:flutter/material.dart';

import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/specialty_entity.dart';

/// Dropdown for selecting medical specialty
class SpecialtyDropdown extends StatelessWidget {
  final List<SpecialtyEntity> specialties;
  final SpecialtyEntity? selectedSpecialty;
  final ValueChanged<SpecialtyEntity?> onChanged;

  const SpecialtyDropdown({
    super.key,
    required this.specialties,
    this.selectedSpecialty,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final languageCode = Localizations.localeOf(context).languageCode;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primary),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<SpecialtyEntity>(
          value: selectedSpecialty,
          hint: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              l10n.select,
              style: TextStyle(color: AppColors.textHintLight, fontSize: 16),
            ),
          ),
          isExpanded: true,
          icon: const Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          borderRadius: BorderRadius.circular(8),
          items: specialties.map((specialty) {
            return DropdownMenuItem<SpecialtyEntity>(
              value: specialty,
              child: Text(
                specialty.getName(languageCode),
                style: const TextStyle(fontSize: 16),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
