import 'package:flutter/material.dart';
import 'add_hardware_page.dart';
import 'hardware_details_page.dart';

class HardwareListPage extends StatelessWidget {
  const HardwareListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample hardware data
    final List<Map<String, dynamic>> hardwareItems = [
      {
        'name': 'Impact Sensor X1',
        'type': 'Sensor',
        'status': 'Active',
        'lastCalibration': '2023-06-15',
        'location': 'Simulator #1'
      },
      {
        'name': '4K Camera Pro',
        'type': 'Camera',
        'status': 'Active',
        'lastCalibration': '2023-05-20',
        'location': 'Simulator #2'
      },
      {
        'name': 'Swing Analyzer 9000',
        'type': 'Analysis Unit',
        'status': 'Needs Maintenance',
        'lastCalibration': '2023-01-10',
        'location': 'Training Room'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hardware Inventory'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddHardwarePage()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: hardwareItems.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: _getHardwareIcon(hardwareItems[index]['type']),
              title: Text(hardwareItems[index]['name']!),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Type: ${hardwareItems[index]['type']}'),
                  Text('Status: ${hardwareItems[index]['status']}'),
                ],
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HardwareDetailsPage(
                      hardwareData: hardwareItems[index],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _getHardwareIcon(String type) {
    IconData icon;
    Color color;

    switch(type.toLowerCase()) {
      case 'sensor':
        icon = Icons.sensors;
        color = Colors.blue;
        break;
      case 'camera':
        icon = Icons.videocam;
        color = Colors.purple;
        break;
      case 'analysis unit':
        icon = Icons.analytics;
        color = Colors.green;
        break;
      default:
        icon = Icons.device_hub;
        color = Colors.grey;
    }

    return CircleAvatar(
      backgroundColor: color.withOpacity(0.2),
      child: Icon(icon, color: color),
    );
  }
}