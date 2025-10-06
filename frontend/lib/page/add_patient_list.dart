import 'package:flutter/material.dart';
import 'package:frontend/page/bed_management_page.dart';
import '../services/api_service.dart';

class AddPatientPage extends StatefulWidget {
  final Map<String, dynamic>? patient;
  const AddPatientPage({super.key, this.patient});

  @override
  State<AddPatientPage> createState() => _AddPatientPageState();
}

class _AddPatientPageState extends State<AddPatientPage> {
  final _formKey = GlobalKey<FormState>();
  final ApiService apiService = ApiService();
  late final nameController =
      TextEditingController(text: widget.patient?['name']);
  late final bedController =
      TextEditingController(text: widget.patient?['bed']);
  late final roomController =
      TextEditingController(text: widget.patient?['room']);
  late final conditionController =
      TextEditingController(text: widget.patient?['condition']);
  late final ageController =
      TextEditingController(text: widget.patient?['age']?.toString());
  late final genderController =
      TextEditingController(text: widget.patient?['gender']);
  late final admittedController =
      TextEditingController(text: widget.patient?['admitted']);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(widget.patient == null ? 'Add New Patient' : 'Edit Patient'),
        backgroundColor: const Color(0xFF6EC1F7),
        foregroundColor: Colors.white,
      ),
      backgroundColor: const Color(0xFFE3F3FF),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (v) => v == null || v.isEmpty ? 'Enter name' : null,
              ),
              TextFormField(
                controller: bedController,
                decoration: const InputDecoration(labelText: 'Bed Number'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Enter bed number' : null,
              ),
              TextFormField(
                controller: roomController,
                decoration: const InputDecoration(labelText: 'Room'),
                validator: (v) => v == null || v.isEmpty ? 'Enter room' : null,
              ),
              TextFormField(
                controller: conditionController,
                decoration: const InputDecoration(labelText: 'Condition'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Enter condition' : null,
              ),
              TextFormField(
                controller: ageController,
                decoration: const InputDecoration(labelText: 'Age'),
                keyboardType: TextInputType.number,
                validator: (v) => v == null || v.isEmpty ? 'Enter age' : null,
              ),
              TextFormField(
                controller: genderController,
                decoration: const InputDecoration(labelText: 'Gender'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Enter gender' : null,
              ),
              TextFormField(
                controller: admittedController,
                decoration: const InputDecoration(
                    labelText: 'Admitted Date (YYYY-MM-DD)'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Enter admitted date' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6EC1F7),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () async {
                  if (_formKey.currentState?.validate() ?? false) {
                    final patientData = {
                      'name': nameController.text,
                      'bed': bedController.text,
                      'room': roomController.text,
                      'condition': conditionController.text,
                      'age': int.tryParse(ageController.text) ?? 0,
                      'gender': genderController.text,
                      'admitted': admittedController.text,
                    };
                    try {
                      if (widget.patient == null) {
                        final createdPatient =
                            await apiService.createPatient(patientData);
                        Navigator.of(context).pop(createdPatient);
                      } else {
                        final updatedPatient = await apiService.updatePatient(
                            widget.patient!['id'].toString(), patientData);
                        Navigator.of(context).pop(updatedPatient);
                      }
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text(
                                'Failed to ${widget.patient == null ? 'add' : 'update'} patient: $e')),
                      );
                    }
                  }
                },
                child: Text(
                    widget.patient == null ? 'Add Patient' : 'Update Patient',
                    style: const TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PatientDetailPage extends StatelessWidget {
  final Map<String, dynamic> patient;
  const PatientDetailPage({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(patient['name']),
        backgroundColor: const Color(0xFF6EC1F7),
        foregroundColor: Colors.white,
      ),
      backgroundColor: const Color(0xFFE3F3FF),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.person, color: Color(0xFF6EC1F7)),
                  title: Text(patient['name'],
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(
                      'Gender: ${patient['gender']} | Age: ${patient['age']}'),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.bed, color: Color(0xFF6EC1F7)),
                  title: Text('Bed Number: ${patient['bed']}'),
                  subtitle: Text('Room: ${patient['room']}'),
                ),
                ListTile(
                  leading: const Icon(Icons.health_and_safety,
                      color: Color(0xFF6EC1F7)),
                  title: Text('Condition: ${patient['condition']}'),
                ),
                ListTile(
                  leading: const Icon(Icons.calendar_today,
                      color: Color(0xFF6EC1F7)),
                  title: Text('Admitted: ${patient['admitted']}'),
                ),
                const SizedBox(height: 24),
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6EC1F7),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: () async {
                            final updatedPatient = await Navigator.of(context)
                                .push<Map<String, dynamic>>(
                              MaterialPageRoute(
                                builder: (context) =>
                                    AddPatientPage(patient: patient),
                              ),
                            );
                            if (updatedPatient != null) {
                              Navigator.of(context).pop(updatedPatient);
                            }
                          },
                          icon: const Icon(Icons.edit),
                          label: const Text('Edit'),
                        ),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color.fromARGB(255, 226, 92, 82),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: () async {
                            final confirm = await showDialog<bool>(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('Confirm Discharge'),
                                content: const Text(
                                    'Are you sure you want to discharge this patient?'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.of(context).pop(false),
                                    child: const Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.of(context).pop(true),
                                    child: const Text('Discharge'),
                                  ),
                                ],
                              ),
                            );
                            if (confirm == true) {
                              try {
                                await ApiService()
                                    .deletePatient(patient['id'].toString());
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text(
                                          'Patient discharged successfully')),
                                );
                                Navigator.of(context).pop('deleted');
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text(
                                          'Failed to discharge patient: $e')),
                                );
                              }
                            }
                          },
                          icon: const Icon(Icons.delete),
                          label: const Text('Discharge'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                BedManagementPage(patient: patient),
                          ),
                        );
                      },
                      icon: const Icon(Icons.bed),
                      label: const Text('Bed Management'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
