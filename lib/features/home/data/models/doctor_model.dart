/// Doctor Model - Data layer representation
class DoctorModel {
  final String id;
  final String nameEn;
  final String nameBn;
  final String specialtyId;
  final String imageUrl;
  final bool isOnline;
  final int experienceYears;
  final double rating;

  const DoctorModel({
    required this.id,
    required this.nameEn,
    required this.nameBn,
    required this.specialtyId,
    required this.imageUrl,
    required this.isOnline,
    required this.experienceYears,
    required this.rating,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['id'] as String,
      nameEn: json['name_en'] as String,
      nameBn: json['name_bn'] as String,
      specialtyId: json['specialty_id'] as String,
      imageUrl: json['image_url'] as String,
      isOnline: json['is_online'] as bool,
      experienceYears: json['experience_years'] as int,
      rating: (json['rating'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name_en': nameEn,
      'name_bn': nameBn,
      'specialty_id': specialtyId,
      'image_url': imageUrl,
      'is_online': isOnline,
      'experience_years': experienceYears,
      'rating': rating,
    };
  }
}
