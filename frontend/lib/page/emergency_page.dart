import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EmergencyPage extends StatefulWidget {
  const EmergencyPage({super.key});

  @override
  State<EmergencyPage> createState() => _EmergencyPageState();
}

class _EmergencyPageState extends State<EmergencyPage> {
  List<Map<String, dynamic>> get _emergencies => [
        {
          'type': 'Cardiac Arrest',
          'room': '201',
          'bed': 'A1',
          'time': '2 min ago',
          'status': 'Active',
          'color': Theme.of(context).colorScheme.error,
        },
        {
          'type': 'Respiratory Failure',
          'room': '305',
          'bed': 'B2',
          'time': '10 min ago',
          'status': 'Resolved',
          'color': Theme.of(context).colorScheme.secondary,
        },
        {
          'type': 'Seizure',
          'room': '102',
          'bed': 'C3',
          'time': '30 min ago',
          'status': 'Active',
          'color': Theme.of(context).colorScheme.error,
        },
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Cases'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      backgroundColor: Colors.transparent,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Active Emergencies',
              style: GoogleFonts.montserrat(
                color: Theme.of(context).textTheme.bodyLarge!.color,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _emergencies.length,
                itemBuilder: (context, index) {
                  final emergency = _emergencies[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: emergency['color'].withOpacity(0.15),
                        child: Icon(Icons.warning,
                            color: emergency['color'], size: 28),
                      ),
                      title: Text(
                        emergency['type'],
                        style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.bold,
                          color: emergency['color'],
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Room: ${emergency['room']} | Bed: ${emergency['bed']}',
                            style: GoogleFonts.montserrat(
                              color:
                                  Theme.of(context).textTheme.bodyMedium!.color,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            'Reported: ${emergency['time']}',
                            style: GoogleFonts.montserrat(
                              color:
                                  Theme.of(context).textTheme.bodyMedium!.color,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      trailing: Chip(
                        label: Text(
                          emergency['status'],
                          style: GoogleFonts.montserrat(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        backgroundColor: emergency['color'],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
