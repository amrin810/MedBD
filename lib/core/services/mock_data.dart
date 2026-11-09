// lib/core/services/mock_data.dart
import '../models/domain_models.dart';

class MockData {
  MockData._();

  static const List<SpecializationModel> specializations = [
    SpecializationModel(id: 's1', name: 'General Practice', icon: '🩺', doctorCount: 38),
    SpecializationModel(id: 's2', name: 'Cardiology', icon: '❤️', doctorCount: 24),
    SpecializationModel(id: 's3', name: 'Dermatology', icon: '✨', doctorCount: 19),
    SpecializationModel(id: 's4', name: 'Pediatrics', icon: '👶', doctorCount: 22),
    SpecializationModel(id: 's5', name: 'Neurology', icon: '🧠', doctorCount: 15),
    SpecializationModel(id: 's6', name: 'Gynecology', icon: '🌸', doctorCount: 28),
    SpecializationModel(id: 's7', name: 'Orthopedics', icon: '🦴', doctorCount: 18),
    SpecializationModel(id: 's8', name: 'Psychiatry', icon: '🧘', doctorCount: 12),
  ];

  static const List<DoctorModel> doctors = [
    DoctorModel(
      id: 'd1',
      name: 'Dr. Ahmed Hossain',
      specialization: 'Cardiology',
      qualifications: 'MBBS, FCPS (Medicine), MD (Cardiology)',
      hospital: 'National Heart Foundation & Research Institute',
      experienceYears: 14,
      consultationFee: 800,
      rating: 4.9,
      totalReviews: 214,
      bmdcNumber: 'A-28491',
      bio: 'Senior consultant cardiologist specializing in preventative cardiology, hypertension management, and echocardiography.',
    ),
    DoctorModel(
      id: 'd2',
      name: 'Dr. Nusrat Jahan',
      specialization: 'Dermatology',
      qualifications: 'MBBS, DDV, FCPS (Dermatology)',
      hospital: 'Dhaka Medical College & Hospital',
      experienceYears: 9,
      consultationFee: 600,
      rating: 4.8,
      totalReviews: 168,
      bmdcNumber: 'A-49210',
      bio: 'Expert dermatologist with extensive experience in clinical dermatology, acne therapies, allergic disorders, and hair restoration.',
    ),
    DoctorModel(
      id: 'd3',
      name: 'Dr. Tanvir Rahman',
      specialization: 'Pediatrics',
      qualifications: 'MBBS, DCH, MD (Pediatrics)',
      hospital: 'Bangladesh Shishu Hospital & Institute',
      experienceYears: 11,
      consultationFee: 700,
      rating: 4.9,
      totalReviews: 189,
      bmdcNumber: 'A-33104',
      bio: 'Child specialist dedicated to neonatal care, childhood infections, nutritional guidance, and pediatric developmental assessments.',
    ),
    DoctorModel(
      id: 'd4',
      name: 'Dr. Farhana Islam',
      specialization: 'Gynecology',
      qualifications: 'MBBS, MS (Gynecology & Obstetrics)',
      hospital: 'Square Hospital, Dhaka',
      experienceYears: 16,
      consultationFee: 1000,
      rating: 4.9,
      totalReviews: 310,
      bmdcNumber: 'A-19842',
      bio: 'Leading gynecologist offering comprehensive prenatal counseling, high-risk pregnancy care, and reproductive health management.',
    ),
    DoctorModel(
      id: 'd5',
      name: 'Dr. Mahbubul Alam',
      specialization: 'General Practice',
      qualifications: 'MBBS, CCD (BIRDEM), MPH',
      hospital: 'BIRDEM General Hospital',
      experienceYears: 8,
      consultationFee: 500,
      rating: 4.7,
      totalReviews: 142,
      bmdcNumber: 'A-55291',
      bio: 'Experienced primary care physician specialized in diabetes management, chronic lifestyle illnesses, and seasonal fevers.',
    ),
  ];

  static List<AppointmentModel> appointments = [
    AppointmentModel(
      id: 'apt-001',
      doctorId: 'd1',
      doctorName: 'Dr. Ahmed Hossain',
      doctorSpecialization: 'Cardiology',
      patientId: 'p1',
      patientName: 'Rahim Chowdhury',
      scheduledAt: DateTime.now().add(const Duration(hours: 3)),
      status: AppointmentStatus.booked,
      fee: 800,
      symptoms: 'Mild chest tightness after fast walking, slight shortness of breath.',
    ),
    AppointmentModel(
      id: 'apt-002',
      doctorId: 'd2',
      doctorName: 'Dr. Nusrat Jahan',
      doctorSpecialization: 'Dermatology',
      patientId: 'p1',
      patientName: 'Rahim Chowdhury',
      scheduledAt: DateTime.now().subtract(const Duration(days: 4)),
      status: AppointmentStatus.completed,
      fee: 600,
      symptoms: 'Dry itchy red rash across forearms for 2 weeks.',
    ),
    AppointmentModel(
      id: 'apt-003',
      doctorId: 'd5',
      doctorName: 'Dr. Mahbubul Alam',
      doctorSpecialization: 'General Practice',
      patientId: 'p1',
      patientName: 'Rahim Chowdhury',
      scheduledAt: DateTime.now().subtract(const Duration(days: 18)),
      status: AppointmentStatus.completed,
      fee: 500,
      symptoms: 'Fever (101F) with shivering, persistent dry cough.',
    ),
  ];

  static List<PrescriptionModel> prescriptions = [
    PrescriptionModel(
      id: 'rx-901',
      appointmentId: 'apt-002',
      doctorName: 'Dr. Nusrat Jahan',
      doctorSpecialization: 'Dermatology',
      bmdcNumber: 'A-49210',
      patientName: 'Rahim Chowdhury',
      patientAge: 26,
      patientGender: 'Male',
      issuedAt: DateTime.now().subtract(const Duration(days: 4)),
      diagnosis: 'Contact Allergic Dermatitis',
      generalAdvice: 'Avoid harsh scented soaps. Keep skin moisturized with petroleum jelly. Do not scratch.',
      followUpDate: DateTime.now().add(const Duration(days: 10)),
      items: const [
        PrescriptionItemModel(
          medicineName: 'Tab. Fexofenadine (Fexo)',
          dosage: '120 mg',
          frequency: '1-0-0 (Once daily)',
          duration: '10 Days',
          instructions: 'Take 30 mins before breakfast',
        ),
        PrescriptionItemModel(
          medicineName: 'Ointment Hydrocortisone 1%',
          dosage: 'Apply thin layer',
          frequency: '0-0-1 (At night)',
          duration: '7 Days',
          instructions: 'Apply gently over affected skin areas only',
        ),
      ],
    ),
  ];

  static List<MedicalRecordModel> medicalRecords = [
    MedicalRecordModel(
      id: 'emr-1',
      title: 'Complete Blood Count (CBC) & ESR',
      category: RecordCategory.labReport,
      date: DateTime.now().subtract(const Duration(days: 5)),
      doctorName: 'Popular Diagnostic Centre',
    ),
    MedicalRecordModel(
      id: 'emr-2',
      title: 'Digital Chest X-Ray P/A View',
      category: RecordCategory.imaging,
      date: DateTime.now().subtract(const Duration(days: 20)),
      doctorName: 'Ibn Sina Diagnostic Lab',
    ),
    MedicalRecordModel(
      id: 'emr-3',
      title: 'Fasting Blood Sugar & Lipid Profile',
      category: RecordCategory.labReport,
      date: DateTime.now().subtract(const Duration(days: 60)),
      doctorName: 'BIRDEM Hospital Lab',
    ),
  ];
}
