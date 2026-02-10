/// Doctor Entity - Domain layer representation
class DoctorEntity {
  final String id;
  final String nameEn;
  final String nameBn;
  final String specialtyId;
  final String imageUrl;
  final bool isOnline;
  final int experienceYears;
  final double rating;

  const DoctorEntity({
    required this.id,
    required this.nameEn,
    required this.nameBn,
    required this.specialtyId,
    required this.imageUrl,
    required this.isOnline,
    required this.experienceYears,
    required this.rating,
  });

  /// Get localized name based on language code
  String getName(String languageCode) {
    return languageCode == 'bn' ? nameBn : nameEn;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DoctorEntity && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
