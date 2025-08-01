import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: Column(
        children: [
          const SizedBox(height: 20),
          // Profile Image
          Center(
            child: CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/ad1.png'),
            ),
          ),
          const SizedBox(height: 24),

          // Expanded Details with Divider
          Expanded(
            child: ListView(
              children: [
                _buildDetailRow("👤 Name", "Jagannath Bhanja"),
                _buildDetailRow("📞 Number", "+91-9876543210"),
                _buildDetailRow("🏢 Tenant", "IOP Technologies"),
                _buildDetailRow("🏗️ ESTD", "2019"),
                _buildDetailRow("🧾 Regd No", "IOP12345"),
                _buildDetailRow("💼 Total Assets", "₹15,00,000"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "$title:",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  value,
                  style: TextStyle(fontSize: 16, color: Colors.grey[800]),
                ),
              ),
            ],
          ),
        ),
        Divider(
          thickness: 0.8,
          color: Colors.grey[300],
          indent: 20,
          endIndent: 20,
        ),
      ],
    );
  }
}
