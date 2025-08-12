import 'package:flutter/material.dart';
import 'add_customer_page.dart';
import 'customer_details_page.dart';

class CustomerListPage extends StatelessWidget {
  const CustomerListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample customer data
    final List<Map<String, dynamic>> customers = [
      {
        'name': 'John Smith',
        'email': 'john@example.com',
        'membership': 'Premium',
        'lastVisit': '2023-06-15',
        'totalVisits': 12
      },
      {
        'name': 'Sarah Johnson',
        'email': 'sarah@example.com',
        'membership': 'Standard',
        'lastVisit': '2023-06-10',
        'totalVisits': 5
      },
      {
        'name': 'Mike Williams',
        'email': 'mike@example.com',
        'membership': 'VIP',
        'lastVisit': '2023-06-18',
        'totalVisits': 25
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Customers'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddCustomerPage()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: customers.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: _getMembershipColor(customers[index]['membership']),
                child: Text(
                  customers[index]['name'][0],
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text(customers[index]['name']!),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(customers[index]['email']!),
                  Text('${customers[index]['membership']} Member'),
                ],
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CustomerDetailsPage(
                      customerData: customers[index],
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