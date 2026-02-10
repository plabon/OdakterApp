/// Specialty Model - Data layer representation
class SpecialtyModel {
  final String id;
  final String nameEn;
  final String nameBn;
  final String? icon;

  const SpecialtyModel({
    required this.id,
    required this.nameEn,
    required this.nameBn,
    this.icon,
  });

  factory SpecialtyModel.fromJson(Map<String, dynamic> json) {
    return SpecialtyModel(
      id: json['id'] as String,
      nameEn: json['name_en'] as String,
      nameBn: json['name_bn'] as String,
      icon: json['icon'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name_en': nameEn, 'name_bn': nameBn, 'icon': icon};
  }
}
