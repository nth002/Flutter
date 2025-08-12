import 'package:flutter/material.dart';

class HardwareDetailsPage extends StatelessWidget {
  final Map<String, dynamic> hardwareData;

  const HardwareDetailsPage({
    super.key,
    required this.hardwareData,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(hardwareData['name']),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('Hardware Name'),
              subtitle: Text(hardwareData['name']),
            ),
            ListTile(
              leading: const Icon(Icons.category),
              title: const Text('Type'),
              subtitle: Text(hardwareData['type']),
            ),
            ListTile(
              leading: Icon(
                Icons.circle,
                color: hardwareData['status'] == 'Active'
                    ? Colors.green
                    : Colors.orange,
                size: 12,
              ),
              title: const Text('Status'),
              subtitle: Text(hardwareData['status']),
            ),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('Last Calibration'),
              subtitle: Text(hardwareData['lastCalibration']),
            ),
            ListTile(
              leading: const Icon(Icons.location_on),
              title: const Text('Location'),
              subtitle: Text(hardwareData['location']),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    // Add calibration functionality
                  },
                  child: const Text('Calibrate'),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Add edit functionality
                  },
                  child: const Text('Edit Hardware'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}