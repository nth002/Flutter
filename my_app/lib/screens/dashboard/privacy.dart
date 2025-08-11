import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 30),
            _buildPolicySection(
              icon: Icons.security,
              title: 'Data Collection',
              content:
                  'We collect only necessary information to provide our services, including name, email, and usage data. This helps improve your experience.',
            ),
            _buildPolicySection(
              icon: Icons.storage,
              title: 'Data Usage',
              content:
                  'Your data is used solely for service operation, improvements, and communication. We never sell your information to third parties.',
            ),
            _buildPolicySection(
              icon: Icons.shield,
              title: 'Data Protection',
              content:
                  'We implement industry-standard security measures including encryption and access controls to protect your personal information.',
            ),
            _buildPolicySection(
              icon: Icons.people,
              title: 'Third Parties',
              content:
                  'We may share data only with trusted partners who assist in service delivery, all bound by strict confidentiality agreements.',
            ),
            _buildPolicySection(
              icon: Icons.settings,
              title: 'Your Rights',
              content:
                  'You may request access, correction, or deletion of your data at any time through your account settings or by contacting us.',
            ),
            const SizedBox(height: 30),
            _buildEffectiveDate(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Last Updated: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Privacy Policy',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        const Divider(thickness: 2),
      ],
    );
  }

  Widget _buildPolicySection({
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 25),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.blue),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  content,
                  style: TextStyle(
                    color: Colors.grey[700],
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEffectiveDate() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Effective Date',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'This policy is effective as of ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}. We may update this policy periodically, with changes reflected here.',
          style: TextStyle(
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}