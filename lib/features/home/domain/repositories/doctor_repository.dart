import '../entities/doctor_entity.dart';

/// Abstract repository for doctors
abstract class DoctorRepository {
  /// Get all doctors
  Future<List<DoctorEntity>> getDoctors();

  /// Get online doctors only
  Future<List<DoctorEntity>> getOnlineDoctors();

  /// Get doctors by specialty
  Future<List<DoctorEntity>> getDoctorsBySpecialty(String specialtyId);

  /// Get doctor by ID
  Future<DoctorEntity?> getDoctorById(String id);
}
