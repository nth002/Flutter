import 'package:flutter/material.dart';

class CustomerDetailsPage extends StatelessWidget {
  final Map<String, dynamic> customerData;

  const CustomerDetailsPage({
    super.key,
    required this.customerData,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(customerData['name']),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 40,
                backgroundColor: _getMembershipColor(customerData['membership']),
                child: Text(
                  customerData['name'][0],
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Customer Name'),
              subtitle: Text(customerData['name']),
            ),
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Email'),
              subtitle: Text(customerData['email']),
            ),
            ListTile(
              leading: const Icon(Icons.card_membership),
              title: const Text('Membership Level'),
              subtitle: Text(customerData['membership']),
            ),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('Last Visit'),
              subtitle: Text(customerData['lastVisit']),
            ),
            ListTile(
              leading: const Icon(Icons.flag),
              title: const Text('Total Visits'),
              subtitle: Text(customerData['totalVisits'].toString()),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    // Add check-in functionality
                  },
                  icon: const Icon(Icons.login),
                  label: const Text('Check In'),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Add edit functionality
                  },
                  child: const Text('Edit Profile'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getMembershipColor(String membership) {
    switch(membership.toLowerCase()) {
      case 'vip':
        return Colors.purple;
      case 'premium':
        return Colors.blue;
      default:
        return Colors.green;
    }
  }
}