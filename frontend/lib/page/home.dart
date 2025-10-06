import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/page/Patient_list_page.dart';
import 'package:frontend/page/add_patient_list.dart';
import 'package:frontend/page/appointments_page.dart';
import 'package:frontend/page/emergency_page.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:frontend/blocs/auth/auth_bloc.dart';
import 'package:frontend/services/api_service.dart';

import 'package:frontend/page/profile.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;
  final List<String> _departments = [
    'Emergency',
    'ICU',
    'Surgery',
    'Pediatrics',
    'Cardiology'
  ];
  int _selectedDepartment = 0;
  int _patientCount = 0;

  @override
  void initState() {
    super.initState();
    _loadPatientCount();
  }

  Future<void> _loadPatientCount() async {
    try {
      final patients = await ApiService().getPatients();
      setState(() {
        _patientCount = patients.length;
      });
    } catch (e) {
      print('Error loading patients: $e'); // Debug print
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load patient count: $e')),
      );
      setState(() {
        _patientCount = 0;
      });
    }
  }

  Future<void> _refreshData() async {
    await _loadPatientCount();
    // Add other refresh calls here if needed (e.g., appointments, critical patients, etc.)
  }

  // Sample patient data
  final List<Map<String, dynamic>> _recentPatients = [
    {
      'id': 1,
      'name': 'John Smith',
      'room': 'Room 201',
      'bed': 'B01',
      'condition': 'Stable',
      'time': '2 hours ago',
      'color': Color(0xFF6EC1F7),
      'gender': 'Male',
      'age': 45,
      'admitted': '2023-10-01',
    },
    {
      'id': 2,
      'name': 'Sarah Johnson',
      'room': 'Room 305',
      'bed': 'B02',
      'condition': 'Critical',
      'time': '30 mins ago',
      'color': Color(0xFFFF6B6B),
      'gender': 'Female',
      'age': 32,
      'admitted': '2023-10-05',
    },
    {
      'id': 3,
      'name': 'Mike Wilson',
      'room': 'Room 102',
      'bed': 'B03',
      'condition': 'Recovering',
      'time': '4 hours ago',
      'color': Color(0xFF4ECDC4),
      'gender': 'Male',
      'age': 28,
      'admitted': '2023-09-28',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFE3F3FF),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // Header section
                _buildHeader(),

                // Main content
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: _refreshData,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Welcome section
                          _buildWelcomeSection(),

                          // Quick stats
                          _buildQuickStats(),

                          // Department tabs
                          _buildDepartmentTabs(screenWidth),

                          // Recent patients section
                          _buildRecentPatientsSection(
                              screenWidth, screenHeight),

                          // Upcoming appointments
                          _buildUpcomingAppointments(),

                          // Add extra space at the bottom for the nav bar
                          const SizedBox(height: 80),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            // Move the bottom navigation bar up a bit from the bottom
            Positioned(
              left: 0,
              right: 0,
              bottom: 1, // Move up from the very bottom
              child: _buildBottomNavigationBar(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        children: [
          // Hospital logo and title
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF6EC1F7),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.medical_services,
                    color: Colors.white, size: 28),
              ),
              const SizedBox(width: 12),
              Text(
                'SMARTCARE',
                style: GoogleFonts.montserrat(
                  color: const Color(0xFF1A3557),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          const Spacer(),

          // Notifications and profile
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FBFF),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE3F3FF)),
                ),
                child: Badge(
                  smallSize: 8,
                  backgroundColor: Colors.red,
                  child: const Icon(Icons.notifications_none,
                      color: Color(0xFF4A6A8A), size: 24),
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                        builder: (context) => const ProfilePage()),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FBFF),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE3F3FF)),
                  ),
                  child: const Icon(Icons.person,
                      color: Color(0xFF4A6A8A), size: 24),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          String username = 'Staff';
          if (state is AuthAuthenticated) {
            username = state.username;
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Welcome To, ',
                      style: GoogleFonts.montserrat(
                        color: const Color(0xFF4A6A8A),
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    TextSpan(
                      text: 'Dr. $username',
                      style: GoogleFonts.montserrat(
                        color: const Color(0xFF1A3557),
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Good ${_getTimeOfDay()}! Ready for your shift?',
                style: GoogleFonts.montserrat(
                  color: const Color(0xFF4A6A8A),
                  fontSize: 16,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildQuickStats() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(
              '$_patientCount', 'Patients', Icons.people_alt, Color(0xFF6EC1F7),
              onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const PatientListPage()),
                  )),
          _buildStatItem('5', 'Critical', Icons.warning, Color(0xFFFF6B6B)),
          _buildStatItem(
              '3', 'Appointments', Icons.schedule, Color(0xFF4ECDC4)),
          _buildStatItem(
              '8', 'Recovered', Icons.health_and_safety, Color(0xFF69F0AE)),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label, IconData icon, Color color,
      {VoidCallback? onTap}) {
    final column = Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: GoogleFonts.montserrat(
            color: const Color(0xFF1A3557),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.montserrat(
            color: const Color(0xFF4A6A8A),
            fontSize: 12,
          ),
        ),
      ],
    );

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: column,
      );
    }
    return column;
  }

  Widget _buildDepartmentTabs(double screenWidth) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(_departments.length, (index) {
            final isSelected = _selectedDepartment == index;
            return Container(
              margin: const EdgeInsets.only(right: 12),
              child: ChoiceChip(
                label: Text(
                  _departments[index],
                  style: GoogleFonts.montserrat(
                    color: isSelected ? Colors.white : const Color(0xFF4A6A8A),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                selected: isSelected,
                selectedColor: const Color(0xFF6EC1F7),
                backgroundColor: const Color(0xFFF8FBFF),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(color: const Color(0xFFE3F3FF), width: 2),
                ),
                onSelected: (_) {
                  setState(() {
                    _selectedDepartment = index;
                  });
                },
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildRecentPatientsSection(double screenWidth, double screenHeight) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Patients',
                style: GoogleFonts.montserrat(
                  color: const Color(0xFF1A3557),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                        builder: (context) => const PatientListPage()),
                  );
                },
                child: Text(
                  'View All',
                  style: GoogleFonts.montserrat(
                    color: const Color(0xFF6EC1F7),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: screenHeight * 0.18,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _recentPatients.length,
              itemBuilder: (context, index) {
                final patient = _recentPatients[index];
                return _buildPatientCard(patient, screenWidth * 0.7);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPatientCard(Map<String, dynamic> patient, double cardWidth) {
    return GestureDetector(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => PatientDetailPage(patient: patient),
            ),
          );
        },
        child: Container(
          width: cardWidth,
          margin: const EdgeInsets.only(right: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: patient['color'].withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.person, color: patient['color'], size: 32),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      patient['name'],
                      style: GoogleFonts.montserrat(
                        color: const Color(0xFF1A3557),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      patient['room'],
                      style: GoogleFonts.montserrat(
                        color: const Color(0xFF4A6A8A),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: _getConditionColor(patient['condition'])
                            .withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        patient['condition'],
                        style: GoogleFonts.montserrat(
                          color: _getConditionColor(patient['condition']),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    patient['time'],
                    style: GoogleFonts.montserrat(
                      color: const Color(0xFF8BA3C7),
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Icon(Icons.arrow_forward_ios,
                      color: const Color(0xFF6EC1F7), size: 16),
                ],
              ),
            ],
          ),
        ));
  }

  Widget _buildUpcomingAppointments() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Upcoming Appointments',
                style: GoogleFonts.montserrat(
                  color: const Color(0xFF1A3557),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                        builder: (context) => const AppointmentsPage()),
                  );
                },
                child: Text(
                  'View All',
                  style: GoogleFonts.montserrat(
                    color: const Color(0xFF6EC1F7),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildAppointmentItem(
              'Dr. Sarah Chen', 'Cardiology Checkup', '10:00 AM'),
          _buildAppointmentItem(
              'Dr. Mike Rodriguez', 'Follow-up Visit', '2:30 PM'),
        ],
      ),
    );
  }

  Widget _buildAppointmentItem(String doctor, String purpose, String time) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FBFF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE3F3FF)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF6EC1F7).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child:
                Icon(Icons.schedule, color: const Color(0xFF6EC1F7), size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doctor,
                  style: GoogleFonts.montserrat(
                    color: const Color(0xFF1A3557),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  purpose,
                  style: GoogleFonts.montserrat(
                    color: const Color(0xFF4A6A8A),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: GoogleFonts.montserrat(
              color: const Color(0xFF6EC1F7),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home, 'Home', 0),
          _buildNavItem(Icons.people, 'Patients', 1),
          _buildNavItem(Icons.emergency, 'Emergency', 2),
          _buildNavItem(Icons.person, 'Profile', 3),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
        _handleNavigation(index);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color:
                isSelected ? const Color(0xFF6EC1F7) : const Color(0xFF8BA3C7),
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.montserrat(
              color: isSelected
                  ? const Color(0xFF6EC1F7)
                  : const Color(0xFF8BA3C7),
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  // Helper methods
  String _getTimeOfDay() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'morning';
    if (hour < 17) return 'afternoon';
    return 'evening';
  }

  Color _getConditionColor(String condition) {
    switch (condition.toLowerCase()) {
      case 'critical':
        return const Color(0xFFFF6B6B);
      case 'stable':
        return const Color(0xFF69F0AE);
      case 'recovering':
        return const Color(0xFFFFD166);
      default:
        return const Color(0xFF6EC1F7);
    }
  }

  void _handleNavigation(int index) {
    switch (index) {
      case 0:
        // Already on home
        break;
      case 1:
        // Navigate to PatientListPage when "Patients" is tapped in the bottom bar
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const PatientListPage()),
        );
        break;
      case 2:
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const EmergencyPage()),
        );
        break;
      case 3:
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const ProfilePage()),
        );
        break;
    }
  }
}
