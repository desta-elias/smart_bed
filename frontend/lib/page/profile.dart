import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/auth/login_registor.dart';
import 'package:frontend/page/appointments_page.dart';
import 'package:frontend/page/Patient_list_page.dart';
import 'package:frontend/page/setting.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:frontend/ui/primary_button.dart';

import 'package:frontend/blocs/auth/auth_bloc.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with TickerProviderStateMixin {
  late AnimationController _waveController;
  late Animation<double> _waveAnimation;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      duration: const Duration(seconds: 6),
      vsync: this,
    )..repeat();
    _waveAnimation =
        Tween<double>(begin: 0, end: 2 * pi).animate(_waveController);
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 24.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Back arrow
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    icon: Icon(
                      Icons.arrow_back_ios,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                // SMARTCARE Header
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.medical_services,
                          color: Colors.white, size: 40),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'SMARTCARE',
                      style: GoogleFonts.montserrat(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                // Avatar
                CircleAvatar(
                  radius: 48,
                  backgroundImage: const AssetImage(
                    'assets/Ellipse 38930.png',
                  ),
                  backgroundColor: Colors.white24,
                ),
                const SizedBox(height: 20),
                // Name
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    String username = 'Staff';
                    String email = 'staff@smartcare.com';

                    if (state is AuthAuthenticated) {
                      username = state.username;
                      email = state.email;
                    }

                    return Column(
                      children: [
                        Text(
                          username,
                          style: GoogleFonts.montserrat(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Email
                        Text(
                          email,
                          style: GoogleFonts.montserrat(
                            color:
                                Theme.of(context).textTheme.bodyMedium?.color,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 16),
                // Edit Profile Button
                PrimaryButton(
                  label: 'Edit Profile',
                  onPressed: () {},
                  icon: Icons.edit,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 32),
                // Features List
                _ProfileFeature(
                  icon: Icons.receipt_long,
                  label: 'My Carries',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const AppointmentsPage(),
                      ),
                    );
                  },
                ),
                _ProfileFeature(
                  icon: Icons.favorite_border,
                  label: 'Patient Records',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const PatientListPage(),
                      ),
                    );
                  },
                ),
                _ProfileFeature(
                  icon: Icons.settings,
                  label: 'Settings',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const SettingPage(),
                      ),
                    );
                  },
                ),
                _ProfileFeature(
                  icon: Icons.help_outline,
                  label: 'Help & Support',
                  onTap: () {},
                ),
                _ProfileFeature(
                  icon: Icons.logout,
                  label: 'Logout',
                  onTap: () {
                    // Show confirmation dialog
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          backgroundColor:
                              Theme.of(context).colorScheme.surface,
                          title: Text(
                            'Logout',
                            style: GoogleFonts.montserrat(
                              color: Theme.of(context).colorScheme.onSurface,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          content: Text(
                            'Are you sure you want to logout?',
                            style: GoogleFonts.montserrat(
                              color:
                                  Theme.of(context).textTheme.bodyMedium?.color,
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(),
                              child: Text(
                                'Cancel',
                                style: GoogleFonts.montserrat(
                                  color: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.color,
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop(); // Close dialog
                                context
                                    .read<AuthBloc>()
                                    .add(AuthLogoutRequested());
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (context) => LoginRegistor(),
                                  ),
                                );
                              },
                              child: Text(
                                'Logout',
                                style: GoogleFonts.montserrat(
                                  color: Theme.of(context).colorScheme.error,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  color: Colors.redAccent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileFeature extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;
  const _ProfileFeature({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon,
          color: color ?? Theme.of(context).colorScheme.primary, size: 28),
      title: Text(
        label,
        style: GoogleFonts.montserrat(
          color: color ?? Theme.of(context).colorScheme.onSurface,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(vertical: 2),
      trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 18),
    );
  }
}
