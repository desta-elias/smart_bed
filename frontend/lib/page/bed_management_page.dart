import 'package:flutter/material.dart';

class BedManagementPage extends StatefulWidget {
  final Map<String, dynamic> patient;

  const BedManagementPage({super.key, required this.patient});

  @override
  State<BedManagementPage> createState() => _BedManagementPageState();
}

class _BedManagementPageState extends State<BedManagementPage> {
  double headValue = 0.5;
  double rightValue = 0.5;
  double leftValue = 0.5;
  double legValue = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bed management'),
        backgroundColor: const Color(0xFF6EC1F7),
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSection(
                'Head part',
                headValue,
                () => setState(
                    () => headValue = (headValue + 0.1).clamp(0.0, 1.0)),
                () => setState(
                    () => headValue = (headValue - 0.1).clamp(0.0, 1.0))),
            _buildSection(
                'Right Side',
                rightValue,
                () => setState(
                    () => rightValue = (rightValue + 0.1).clamp(0.0, 1.0)),
                () => setState(
                    () => rightValue = (rightValue - 0.1).clamp(0.0, 1.0))),
            _buildSection(
                'Left Side',
                leftValue,
                () => setState(
                    () => leftValue = (leftValue + 0.1).clamp(0.0, 1.0)),
                () => setState(
                    () => leftValue = (leftValue - 0.1).clamp(0.0, 1.0))),
            _buildSection(
                'Leg Side',
                legValue,
                () =>
                    setState(() => legValue = (legValue + 0.1).clamp(0.0, 1.0)),
                () => setState(
                    () => legValue = (legValue - 0.1).clamp(0.0, 1.0))),
            const Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () => setState(() {
                  headValue = 0.5;
                  rightValue = 0.5;
                  leftValue = 0.5;
                  legValue = 0.5;
                }),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                child: const Text('Rest position'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
      String label, double value, VoidCallback onPlus, VoidCallback onMinus) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.lightBlue,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: onMinus,
              style: ElevatedButton.styleFrom(
                shape: const CircleBorder(),
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.blue, width: 2),
                padding: const EdgeInsets.all(12),
              ),
              child: const Icon(Icons.remove),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: LinearProgressIndicator(
                value: value,
                backgroundColor: Colors.grey[300],
                color: Colors.green,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(width: 16),
            ElevatedButton(
              onPressed: onPlus,
              style: ElevatedButton.styleFrom(
                shape: const CircleBorder(),
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.blue, width: 2),
                padding: const EdgeInsets.all(12),
              ),
              child: const Icon(Icons.add),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          '${(value * 100).round()}%',
          style: const TextStyle(
            color: Colors.lightBlue,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
