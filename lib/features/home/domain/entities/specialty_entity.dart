/// Specialty Entity - Domain layer representation
class SpecialtyEntity {
  final String id;
  final String nameEn;
  final String nameBn;
  final String? icon;

  const SpecialtyEntity({
    required this.id,
    required this.nameEn,
    required this.nameBn,
    this.icon,
  });

  /// Get localized name based on language code
  String getName(String languageCode) {
    return languageCode == 'bn' ? nameBn : nameEn;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SpecialtyEntity && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
