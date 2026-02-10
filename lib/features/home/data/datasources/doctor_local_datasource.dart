import '../models/doctor_model.dart';

/// Static data source for doctors
class DoctorLocalDataSource {
  /// Static list of doctors with placeholder images
  static const List<Map<String, dynamic>> _doctorsData = [
    {
      'id': 'doc_1',
      'name_en': 'Dr. Karim Ahmed',
      'name_bn': 'ডাঃ করিম আহমেদ',
      'specialty_id': 'general',
      'image_url':
          'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?w=200&h=200&fit=crop&crop=face',
      'is_online': true,
      'experience_years': 10,
      'rating': 4.8,
    },
    {
      'id': 'doc_2',
      'name_en': 'Dr. Fatima Rahman',
      'name_bn': 'ডাঃ ফাতিমা রহমান',
      'specialty_id': 'gynecology',
      'image_url':
          'https://images.unsplash.com/photo-1594824476967-48c8b964273f?w=200&h=200&fit=crop&crop=face',
      'is_online': true,
      'experience_years': 15,
      'rating': 4.9,
    },
    {
      'id': 'doc_3',
      'name_en': 'Dr. Robert Smith',
      'name_bn': 'ডাঃ রবার্ট স্মিথ',
      'specialty_id': 'cardiology',
      'image_url':
          'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=200&h=200&fit=crop&crop=face',
      'is_online': true,
      'experience_years': 20,
      'rating': 4.9,
    },
    {
      'id': 'doc_4',
      'name_en': 'Dr. Sarah Khan',
      'name_bn': 'ডাঃ সারাহ খান',
      'specialty_id': 'pediatrics',
      'image_url':
          'https://images.unsplash.com/photo-1651008376811-b90baee60c1f?w=200&h=200&fit=crop&crop=face',
      'is_online': true,
      'experience_years': 8,
      'rating': 4.7,
    },
    {
      'id': 'doc_5',
      'name_en': 'Dr. Rahim Hossain',
      'name_bn': 'ডাঃ রহিম হোসেন',
      'specialty_id': 'medicine',
      'image_url':
          'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=200&h=200&fit=crop&crop=face',
      'is_online': true,
      'experience_years': 12,
      'rating': 4.6,
    },
    {
      'id': 'doc_6',
      'name_en': 'Dr. Ayesha Begum',
      'name_bn': 'ডাঃ আয়েশা বেগম',
      'specialty_id': 'general',
      'image_url':
          'https://images.unsplash.com/photo-1527613426441-4da17471b66d?w=200&h=200&fit=crop&crop=face',
      'is_online': false,
      'experience_years': 5,
      'rating': 4.5,
    },
  ];

  /// Get all doctors
  Future<List<DoctorModel>> getDoctors() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));
    return _doctorsData.map((e) => DoctorModel.fromJson(e)).toList();
  }

  /// Get online doctors only
  Future<List<DoctorModel>> getOnlineDoctors() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _doctorsData
        .where((e) => e['is_online'] == true)
        .map((e) => DoctorModel.fromJson(e))
        .toList();
  }

  /// Get doctors by specialty
  Future<List<DoctorModel>> getDoctorsBySpecialty(String specialtyId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _doctorsData
        .where((e) => e['specialty_id'] == specialtyId)
        .map((e) => DoctorModel.fromJson(e))
        .toList();
  }

  /// Get doctor by ID
  Future<DoctorModel?> getDoctorById(String id) async {
    await Future.delayed(const Duration(milliseconds: 100));
    try {
      final data = _doctorsData.firstWhere((e) => e['id'] == id);
      return DoctorModel.fromJson(data);
    } catch (_) {
      return null;
    }
  }
}
