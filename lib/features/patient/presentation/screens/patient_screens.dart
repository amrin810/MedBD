// lib/features/patient/presentation/screens/patient_screens.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/constants/route_constants.dart';
import '../../../../core/models/domain_models.dart';
import '../../../../core/services/mock_data.dart';
import '../../../../core/widgets/shared_widgets.dart';

class PatientMainShell extends StatefulWidget {
  final Widget child;
  const PatientMainShell({super.key, required this.child});

  @override
  State<PatientMainShell> createState() => _PatientMainShellState();
}

class _PatientMainShellState extends State<PatientMainShell> {
  int _currentIndex = 0;

  void _onItemTapped(int index) {
    setState(() => _currentIndex = index);
    switch (index) {
      case 0:
        context.go(RouteConstants.patientHome);
        break;
      case 1:
        context.go(RouteConstants.doctorDirectory);
        break;
      case 2:
        context.go(RouteConstants.patientAppointments);
        break;
      case 3:
        context.go(RouteConstants.emrTimeline);
        break;
      case 4:
        context.go(RouteConstants.patientProfile);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _onItemTapped,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.search_outlined), selectedIcon: Icon(Icons.search), label: 'Doctors'),
          NavigationDestination(icon: Icon(Icons.calendar_today_outlined), selectedIcon: Icon(Icons.calendar_month), label: 'Appointments'),
          NavigationDestination(icon: Icon(Icons.folder_shared_outlined), selectedIcon: Icon(Icons.folder_shared), label: 'EMR Records'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class PatientDashboardScreen extends StatelessWidget {
  const PatientDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final nextAppointment = MockData.appointments.first;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Welcome back 👋', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
            const Text('Rahim Chowdhury', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Quick bar
            InkWell(
              onTap: () => context.go(RouteConstants.doctorDirectory),
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: AppColors.textSecondary),
                    SizedBox(width: 12),
                    Text('Search doctor, specialty or hospital...', style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // NEXT APPOINTMENT BANNER
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(18),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text('UPCOMING CONSULTATION', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                      ),
                      const Text('Today • 3:00 PM', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(nextAppointment.doctorName, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(nextAppointment.doctorSpecialization, style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 13)),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.primary,
                      minimumSize: const Size(double.infinity, 44),
                    ),
                    icon: const Icon(Icons.video_call, size: 22),
                    label: const Text('Enter Consultation Room', style: TextStyle(fontWeight: FontWeight.bold)),
                    onPressed: () => context.push('/consultation/${nextAppointment.id}'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // SPECIALTIES
            SectionHeader(
              title: 'Specializations',
              onSeeAll: () => context.go(RouteConstants.doctorDirectory),
            ),
            SizedBox(
              height: 98,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: MockData.specializations.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final spec = MockData.specializations[index];
                  return InkWell(
                    onTap: () => context.go(RouteConstants.doctorDirectory),
                    child: Container(
                      width: 82,
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(spec.icon, style: const TextStyle(fontSize: 28)),
                          const SizedBox(height: 6),
                          Text(
                            spec.name,
                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),

            // TOP DOCTORS
            SectionHeader(
              title: 'Top Verified Doctors',
              onSeeAll: () => context.go(RouteConstants.doctorDirectory),
            ),
            ...MockData.doctors.take(3).map(
              (doc) => DoctorCard(
                doctor: doc,
                onTap: () => context.push('/patient/doctor/${doc.id}'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DoctorDirectoryScreen extends StatefulWidget {
  const DoctorDirectoryScreen({super.key});

  @override
  State<DoctorDirectoryScreen> createState() => _DoctorDirectoryScreenState();
}

class _DoctorDirectoryScreenState extends State<DoctorDirectoryScreen> {
  String _selectedSpec = 'All';
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filteredDoctors = MockData.doctors.where((d) {
      final matchesSpec = _selectedSpec == 'All' || d.specialization == _selectedSpec;
      final matchesQuery = _query.isEmpty ||
          d.name.toLowerCase().contains(_query.toLowerCase()) ||
          d.specialization.toLowerCase().contains(_query.toLowerCase());
      return matchesSpec && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Find Doctors')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (val) => setState(() => _query = val),
              decoration: const InputDecoration(
                hintText: 'Search by doctor name or specialty...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('All'),
                  selected: _selectedSpec == 'All',
                  onSelected: (_) => setState(() => _selectedSpec = 'All'),
                ),
                ...MockData.specializations.map(
                  (s) => Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: FilterChip(
                      label: Text(s.name),
                      selected: _selectedSpec == s.name,
                      onSelected: (_) => setState(() => _selectedSpec = s.name),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredDoctors.length,
              itemBuilder: (context, index) {
                final doc = filteredDoctors[index];
                return DoctorCard(
                  doctor: doc,
                  onTap: () => context.push('/patient/doctor/${doc.id}'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class DoctorDetailScreen extends StatelessWidget {
  final String doctorId;
  const DoctorDetailScreen({super.key, required this.doctorId});

  @override
  Widget build(BuildContext context) {
    final doctor = MockData.doctors.firstWhere((d) => d.id == doctorId, orElse: () => MockData.doctors.first);

    return Scaffold(
      appBar: AppBar(title: Text(doctor.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: AppColors.primaryLight,
                  child: Text(
                    doctor.name.split(' ').map((e) => e[0]).take(2).join(),
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.primary),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(doctor.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(doctor.specialization, style: const TextStyle(fontSize: 15, color: AppColors.secondary, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 4),
                      Text(doctor.hospital, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(6)),
                        child: Text('BMDC: ${doctor.bmdcNumber} • Verified', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.success)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // STATS ROW
            Row(
              children: [
                _buildStat('Patients', '1,400+'),
                _buildStat('Experience', '${doctor.experienceYears} Years'),
                _buildStat('Rating', '${doctor.rating} ⭐'),
              ],
            ),
            const SizedBox(height: 24),

            const Text('Qualifications & Degrees', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(doctor.qualifications, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.4)),
            const SizedBox(height: 20),

            const Text('About Doctor', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(doctor.bio, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.5)),
            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Consultation Fee', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                  Text('৳${doctor.consultationFee.toInt()} BDT', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primary)),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: () => context.push('/patient/doctor/${doctor.id}/book'),
            child: const Text('Book Appointment'),
          ),
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primary)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}

class SlotBookingScreen extends StatefulWidget {
  final String doctorId;
  const SlotBookingScreen({super.key, required this.doctorId});

  @override
  State<SlotBookingScreen> createState() => _SlotBookingScreenState();
}

class _SlotBookingScreenState extends State<SlotBookingScreen> {
  DateTime _selectedDate = DateTime.now();
  String? _selectedSlot;
  final _symptomsCtrl = TextEditingController();

  final List<String> _slots = [
    '09:00 AM', '09:20 AM', '09:40 AM',
    '10:00 AM', '10:20 AM', '10:40 AM',
    '04:00 PM', '04:20 PM', '04:40 PM',
    '05:00 PM', '05:20 PM', '05:40 PM',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Appointment Slot')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Choose Date', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            CalendarDatePicker(
              initialDate: _selectedDate,
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 30)),
              onDateChanged: (d) => setState(() => _selectedDate = d),
            ),
            const SizedBox(height: 20),

            const Text('Available Consultation Slots', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Text('Each slot is strictly 20 minutes (Protected against double booking)', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
            const SizedBox(height: 12),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _slots.map((slot) {
                final isSelected = _selectedSlot == slot;
                return ChoiceChip(
                  label: Text(slot),
                  selected: isSelected,
                  onSelected: (selected) => setState(() => _selectedSlot = selected ? slot : null),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            const Text('Symptoms & Health Concerns (Optional)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: _symptomsCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Describe your symptoms for the doctor prior to call...',
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: _selectedSlot == null
                ? null
                : () {
                    context.go(RouteConstants.bookingSuccess);
                  },
            child: Text(_selectedSlot == null ? 'Select a time slot' : 'Confirm Booking (৳800)'),
          ),
        ),
      ),
    );
  }
}

class BookingSuccessScreen extends StatelessWidget {
  const BookingSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(color: AppColors.secondaryLight, borderRadius: BorderRadius.circular(30)),
                child: const Icon(Icons.check_circle_outline_rounded, size: 72, color: AppColors.secondary),
              ),
              const SizedBox(height: 24),
              const Text('Appointment Confirmed!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              const SizedBox(height: 10),
              const Text(
                'Your consultation slot has been reserved in PostgreSQL with transactional concurrency locking. You can enter the consultation room when the session starts.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 14, height: 1.5),
              ),
              const SizedBox(height: 36),
              FilledButton(
                onPressed: () => context.go(RouteConstants.patientAppointments),
                child: const Text('View My Appointments'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => context.go(RouteConstants.patientHome),
                child: const Text('Back to Home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PatientAppointmentsScreen extends StatelessWidget {
  const PatientAppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Consultations'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Upcoming'),
              Tab(text: 'Past Consultations'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildAppointmentCard(
                  context,
                  appointment: MockData.appointments.first,
                  isUpcoming: true,
                ),
              ],
            ),
            ListView(
              padding: const EdgeInsets.all(16),
              children: MockData.appointments.skip(1).map((apt) {
                return _buildAppointmentCard(context, appointment: apt, isUpcoming: false);
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppointmentCard(BuildContext context, {required AppointmentModel appointment, required bool isUpcoming}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(appointment.doctorName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                AppointmentStatusBadge(status: appointment.status),
              ],
            ),
            const SizedBox(height: 4),
            Text(appointment.doctorSpecialization, style: const TextStyle(color: AppColors.secondary, fontSize: 13, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.schedule, size: 16, color: AppColors.textSecondary),
                const SizedBox(width: 6),
                Text('Today at 3:00 PM', style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                const Spacer(),
                Text('৳${appointment.fee.toInt()}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.primary)),
              ],
            ),
            if (isUpcoming) ...[
              const SizedBox(height: 14),
              FilledButton.icon(
                icon: const Icon(Icons.video_call),
                label: const Text('Join Consultation'),
                onPressed: () => context.push('/consultation/${appointment.id}'),
              ),
            ] else ...[
              const SizedBox(height: 10),
              OutlinedButton.icon(
                icon: const Icon(Icons.description_outlined),
                label: const Text('View Prescription'),
                onPressed: () => context.push('/prescription/rx-901'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class EMRTimelineScreen extends StatelessWidget {
  const EMRTimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Electronic Medical Records'),
        actions: [
          IconButton(
            icon: const Icon(Icons.upload_file),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('File Upload: Select PDF/Image report from device')));
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Icon(Icons.lock_outline, size: 20, color: AppColors.primary),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Protected by PostgreSQL Row Level Security (RLS). Only you and your authorized attending doctors can access these records.',
                    style: TextStyle(fontSize: 12, color: AppColors.primaryDark),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...MockData.medicalRecords.map((record) {
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.secondaryLight,
                  child: Icon(
                    record.category == RecordCategory.labReport ? Icons.science_outlined : Icons.image_outlined,
                    color: AppColors.secondary,
                  ),
                ),
                title: Text(record.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                subtitle: Text('${record.doctorName} • 5 days ago'),
                trailing: const Icon(Icons.visibility_outlined, color: AppColors.primary),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Viewing ${record.title} (Protected Signed URL)')));
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}

class PrescriptionListScreen extends StatelessWidget {
  const PrescriptionListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Digital Prescriptions')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: MockData.prescriptions.map((rx) {
          return Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppColors.primaryLight,
                child: Icon(Icons.medical_information, color: AppColors.primary),
              ),
              title: Text('Prescription by ${rx.doctorName}', style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${rx.doctorSpecialization} • Dx: ${rx.diagnosis}'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => context.push('/prescription/${rx.id}'),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class PrescriptionDetailScreen extends StatelessWidget {
  final String prescriptionId;
  const PrescriptionDetailScreen({super.key, required this.prescriptionId});

  @override
  Widget build(BuildContext context) {
    final rx = MockData.prescriptions.first;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Prescription Letterhead'),
        actions: [
          IconButton(
            icon: const Icon(Icons.download_rounded),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Generating vector PDF prescription...')));
            },
          ),
          IconButton(
            icon: const Icon(Icons.print_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // DOCTOR HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(rx.doctorName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary)),
                      Text(rx.doctorSpecialization, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.secondary)),
                      Text('BMDC Reg No: ${rx.bmdcNumber}', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(8)),
                    child: const Text('MedBD', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
                  ),
                ],
              ),
              const Divider(height: 28),

              // PATIENT INFO
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Patient: ${rx.patientName}', style: const TextStyle(fontWeight: FontWeight.w600)),
                  Text('Age/Sex: ${rx.patientAge}Y / ${rx.patientGender}', style: const TextStyle(color: AppColors.textSecondary)),
                ],
              ),
              const SizedBox(height: 14),

              Text('Diagnosis: ${rx.diagnosis}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              const Divider(height: 28),

              // RX SYMBOL
              const Text('℞', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.primary)),
              const SizedBox(height: 10),

              ...rx.items.asMap().entries.map((entry) {
                final idx = entry.key + 1;
                final item = entry.value;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('$idx. ${item.medicineName}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 3),
                      Text('    ${item.dosage} — ${item.frequency} for ${item.duration}', style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                      if (item.instructions.isNotEmpty)
                        Text('    Note: ${item.instructions}', style: const TextStyle(fontSize: 12, color: AppColors.accent, fontStyle: FontStyle.italic)),
                    ],
                  ),
                );
              }),

              const Divider(height: 28),
              const Text('Doctor Advice / Instructions:', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(rx.generalAdvice, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.4)),
              const SizedBox(height: 32),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Digitally Signed & Verified\nvia MedBD Cloud Platform', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(height: 1, width: 120, color: AppColors.textSecondary),
                      const SizedBox(height: 4),
                      Text('Dr. Signature (${rx.bmdcNumber})', style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PatientProfileScreen extends StatelessWidget {
  const PatientProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(
            child: CircleAvatar(
              radius: 44,
              backgroundColor: AppColors.primaryLight,
              child: Text('RC', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.primary)),
            ),
          ),
          const SizedBox(height: 12),
          const Center(child: Text('Rahim Chowdhury', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
          const Center(child: Text('+880 1712 345678 • patient@medbd.com', style: TextStyle(color: AppColors.textSecondary, fontSize: 13))),
          const SizedBox(height: 24),

          _buildProfileTile(Icons.medical_services_outlined, 'Prescriptions History', () => context.push(RouteConstants.prescriptionList)),
          _buildProfileTile(Icons.folder_shared_outlined, 'EMR Health Vault', () => context.push(RouteConstants.emrTimeline)),
          _buildProfileTile(Icons.health_and_safety_outlined, 'Blood Group & Allergies (B+)', () {}),
          _buildProfileTile(Icons.help_outline, 'Help & Support', () {}),
          _buildProfileTile(Icons.logout, 'Log Out', () => context.go(RouteConstants.login), isDestructive: true),
        ],
      ),
    );
  }

  Widget _buildProfileTile(IconData icon, String title, VoidCallback onTap, {bool isDestructive = false}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: isDestructive ? AppColors.error : AppColors.primary),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.w600, color: isDestructive ? AppColors.error : AppColors.textPrimary)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14),
        onTap: onTap,
      ),
    );
  }
}
