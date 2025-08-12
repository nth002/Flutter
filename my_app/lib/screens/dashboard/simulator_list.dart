import 'package:flutter/material.dart';
import 'add_simulator_page.dart';
import 'simulator_details_page.dart';

class SimulatorListPage extends StatelessWidget {
  const SimulatorListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample simulator data
    final List<Map<String, dynamic>> simulators = [
      {
        'model': 'ProSwing 3000',
        'location': 'Main Lounge',
        'status': 'Active',
        'lastMaintenance': '2023-05-15'
      },
      {
        'model': 'EliteGolf X',
        'location': 'VIP Room',
        'status': 'Active',
        'lastMaintenance': '2023-06-20'
      },
      {
        'model': 'SwingMaster Pro',
        'location': 'Training Area',
        'status': 'Maintenance',
        'lastMaintenance': '2023-04-10'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Simulators'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddSimulatorPage()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: simulators.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.green,
                child: Icon(Icons.golf_course, color: Colors.white),
              ),
              title: Text(simulators[index]['model']!),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Location: ${simulators[index]['location']}'),
                  Text('Status: ${simulators[index]['status']}'),
                ],
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SimulatorDetailsPage(
                      simulatorData: simulators[index],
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
}