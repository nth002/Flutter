import 'package:flutter/material.dart';

class TermsConditionsPage extends StatelessWidget {
  const TermsConditionsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms & Conditions'),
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
            _buildSection(
              title: '1. Acceptance of Terms',
              content:
                  'By accessing or using our services, you agree to be bound by these terms. If you disagree with any part, you may not access the service.',
            ),
            _buildSection(
              title: '2. User Responsibilities',
              content:
                  'You agree not to misuse the services or help others do so. This includes not accessing the service through unauthorized means.',
            ),
            _buildSection(
              title: '3. Intellectual Property',
              content:
                  'All content and trademarks remain the property of our company. Unauthorized use may violate copyright and other laws.',
            ),
            _buildSection(
              title: '4. Termination',
              content:
                  'We may terminate access immediately if you violate these terms. All provisions surviving termination will remain in effect.',
            ),
            _buildSection(
              title: '5. Governing Law',
              content:
                  'These terms shall be governed by the laws of [Your Country] without regard to its conflict of law provisions.',
            ),
            const SizedBox(height: 30),
            _buildAcceptButton(context),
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
          'Terms & Conditions',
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

  Widget _buildSection({required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[700],
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAcceptButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: () => Navigator.pop(context),
        child: const Text(
          'I Accept',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}