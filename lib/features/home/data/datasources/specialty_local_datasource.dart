import '../models/specialty_model.dart';

/// Static data source for specialties
class SpecialtyLocalDataSource {
  /// Static list of medical specialties
  static const List<Map<String, dynamic>> _specialtiesData = [
    {
      'id': 'pediatrics',
      'name_en': 'Pediatrics',
      'name_bn': 'শিশু',
      'icon': 'child_care',
    },
    {
      'id': 'gynecology',
      'name_en': 'Gynecology & Obstetrics',
      'name_bn': 'গাইনি ও অবস',
      'icon': 'pregnant_woman',
    },
    {
      'id': 'general',
      'name_en': 'General Medicine',
      'name_bn': 'সাধারণ চিকিৎসা',
      'icon': 'medical_services',
    },
    {
      'id': 'medicine',
      'name_en': 'Medicine',
      'name_bn': 'মেডিসিন',
      'icon': 'medication',
    },
    {
      'id': 'cardiology',
      'name_en': 'Heart / Cardiology',
      'name_bn': 'হার্ট / কার্ডিও',
      'icon': 'favorite',
    },
  ];

  /// Get all specialties
  Future<List<SpecialtyModel>> getSpecialties() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));
    return _specialtiesData.map((e) => SpecialtyModel.fromJson(e)).toList();
  }

  /// Get specialty by ID
  Future<SpecialtyModel?> getSpecialtyById(String id) async {
    await Future.delayed(const Duration(milliseconds: 100));
    try {
      final data = _specialtiesData.firstWhere((e) => e['id'] == id);
      return SpecialtyModel.fromJson(data);
    } catch (_) {
      return null;
    }
  }
}
