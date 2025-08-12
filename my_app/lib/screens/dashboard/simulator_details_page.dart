import 'package:flutter/material.dart';

class SimulatorDetailsPage extends StatelessWidget {
  final Map<String, dynamic> simulatorData;

  const SimulatorDetailsPage({
    super.key,
    required this.simulatorData,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(simulatorData['model']),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('Model'),
              subtitle: Text(simulatorData['model']),
            ),
            ListTile(
              leading: const Icon(Icons.location_on),
              title: const Text('Location'),
              subtitle: Text(simulatorData['location']),
            ),
            ListTile(
              leading: Icon(
                Icons.circle,
                color: simulatorData['status'] == 'Active'
                    ? Colors.green
                    : Colors.orange,
                size: 12,
              ),
              title: const Text('Status'),
              subtitle: Text(simulatorData['status']),
            ),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('Last Maintenance'),
              subtitle: Text(simulatorData['lastMaintenance']),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Add edit functionality
              },
              child: const Text('Edit Simulator'),
            ),
          ],
        ),
      ),
    );
  }
}