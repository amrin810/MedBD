// lib/core/models/domain_models.dart

enum UserRole { patient, doctor, admin }
enum AppointmentStatus { booked, inProgress, completed, cancelled }
enum VerificationStatus { pending, approved, rejected }
enum RecordCategory { labReport, imaging, prescription, other }

class SpecializationModel {
  final String id;
  final String name;
  final String icon;
  final int doctorCount;

  const SpecializationModel({
    required this.id,
    required this.name,
    required this.icon,
    this.doctorCount = 0,
  });
}

class DoctorModel {
  final String id;
  final String name;
  final String specialization;
  final String qualifications;
  final String hospital;
  final int experienceYears;
  final double consultationFee;
  final double rating;
  final int totalReviews;
  final String bmdcNumber;
  final String bio;
  final String avatarUrl;
  final VerificationStatus verificationStatus;

  const DoctorModel({
    required this.id,
    required this.name,
    required this.specialization,
    required this.qualifications,
    required this.hospital,
    required this.experienceYears,
    required this.consultationFee,
    required this.rating,
    required this.totalReviews,
    required this.bmdcNumber,
    required this.bio,
    this.avatarUrl = '',
    this.verificationStatus = VerificationStatus.approved,
  });
}

class AppointmentModel {
  final String id;
  final String doctorId;
  final String doctorName;
  final String doctorSpecialization;
  final String patientId;
  final String patientName;
  final DateTime scheduledAt;
  final AppointmentStatus status;
  final double fee;
  final String symptoms;

  const AppointmentModel({
    required this.id,
    required this.doctorId,
    required this.doctorName,
    required this.doctorSpecialization,
    required this.patientId,
    required this.patientName,
    required this.scheduledAt,
    required this.status,
    required this.fee,
    this.symptoms = '',
  });
}

class PrescriptionItemModel {
  final String medicineName;
  final String dosage;
  final String frequency;
  final String duration;
  final String instructions;

  const PrescriptionItemModel({
    required this.medicineName,
    required this.dosage,
    required this.frequency,
    required this.duration,
    required this.instructions,
  });
}

class PrescriptionModel {
  final String id;
  final String appointmentId;
  final String doctorName;
  final String doctorSpecialization;
  final String bmdcNumber;
  final String patientName;
  final int patientAge;
  final String patientGender;
  final DateTime issuedAt;
  final String diagnosis;
  final String generalAdvice;
  final DateTime? followUpDate;
  final List<PrescriptionItemModel> items;

  const PrescriptionModel({
    required this.id,
    required this.appointmentId,
    required this.doctorName,
    required this.doctorSpecialization,
    required this.bmdcNumber,
    required this.patientName,
    required this.patientAge,
    required this.patientGender,
    required this.issuedAt,
    required this.diagnosis,
    required this.generalAdvice,
    this.followUpDate,
    required this.items,
  });
}

class MedicalRecordModel {
  final String id;
  final String title;
  final RecordCategory category;
  final DateTime date;
  final String doctorName;
  final String fileUrl;

  const MedicalRecordModel({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.doctorName,
    this.fileUrl = '',
  });
}
