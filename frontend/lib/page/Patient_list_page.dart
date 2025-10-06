import 'package:flutter/material.dart';
import 'package:frontend/page/add_patient_list.dart';
import '../services/api_service.dart';

class PatientListPage extends StatefulWidget {
  const PatientListPage({super.key});

  @override
  State<PatientListPage> createState() => _PatientListPageState();
}

class _PatientListPageState extends State<PatientListPage> {
  final ApiService apiService = ApiService();
  List<Map<String, dynamic>> _patients = [];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadPatients();
  }

  Future<void> _loadPatients() async {
    try {
      final patients = await apiService.getPatients();
      setState(() {
        _patients = List<Map<String, dynamic>>.from(patients);
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load patients: $e')),
      );
    }
  }

  void _handlePatientResult(Map<String, dynamic> patient) {
    setState(() {
      final index = _patients.indexWhere((p) => p['id'] == patient['id']);
      if (index != -1) {
        _patients[index] = patient;
      } else {
        _patients.insert(0, patient);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Patient List'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Icon(Icons.person_add),
                  label: const Text(
                    'New Patient',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  onPressed: () async {
                    final newPatient =
                        await Navigator.of(context).push<Map<String, dynamic>>(
                      MaterialPageRoute(
                        builder: (context) => const AddPatientPage(),
                      ),
                    );
                    if (newPatient != null) {
                      _handlePatientResult(newPatient);
                    }
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search patients by name...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => setState(() => _searchQuery = value),
            ),
          ),
          Expanded(
            child: Builder(builder: (context) {
              final filteredPatients = _patients
                  .where((p) => p['name']
                      .toString()
                      .toLowerCase()
                      .contains(_searchQuery.toLowerCase()))
                  .toList();
              return ListView.builder(
                itemCount: filteredPatients.length,
                itemBuilder: (context, index) {
                  final patient = filteredPatients[index];
                  return Card(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Theme.of(context)
                            .colorScheme
                            .primary
                            .withOpacity(0.2),
                        child: Icon(
                          Icons.bed,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      title: Text(
                        patient['name'],
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        'Bed: ${patient['bed']} | Room: ${patient['room']} | Condition: ${patient['condition']}',
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                      onTap: () async {
                        final result = await Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                PatientDetailPage(patient: patient),
                          ),
                        );
                        if (result == 'deleted') {
                          setState(() {
                            _patients
                                .removeWhere((p) => p['id'] == patient['id']);
                          });
                        } else if (result is Map<String, dynamic>) {
                          _handlePatientResult(result);
                        }
                      },
                    ),
                  );
                },
              );
            }),
          )
        ],
      ),
    );
  }
}
