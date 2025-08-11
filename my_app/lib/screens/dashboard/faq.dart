import 'package:flutter/material.dart';

class FAQPage extends StatefulWidget {
  @override
  _FAQPageState createState() => _FAQPageState();
}

class _FAQPageState extends State<FAQPage> {
  final List<FAQItem> _faqs = [
    FAQItem(
      question: "How do I reset my password?",
      answer: "Go to Settings > Account > Change Password. You'll receive an email with instructions to reset your password.",
    ),
    FAQItem(
      question: "Where can I update my payment method?",
      answer: "Navigate to your Profile > Payment Settings. Here you can add, remove, or update your payment methods.",
    ),
    FAQItem(
      question: "How do I contact customer support?",
      answer: "You can reach us 24/7 through the Contact Us page in the app or by emailing support@example.com.",
    ),
    FAQItem(
      question: "What's your refund policy?",
      answer: "We offer 30-day money back guarantee for all subscriptions. Visit our Refund Policy page for details.",
    ),
    FAQItem(
      question: "How do I cancel my subscription?",
      answer: "Go to Account > Subscriptions and select 'Cancel Subscription'. Your access will continue until the end of your billing period.",
    ),
  ];

  int? _expandedIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FAQs"),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            children: [
              // Header with search
              _buildSearchHeader(),
              const SizedBox(height: 20),
              
              // FAQ List
              ..._faqs.asMap().entries.map((entry) {
                final index = entry.key;
                final faq = entry.value;
                return _buildFAQCard(faq, index);
              }).toList(),
              
              const SizedBox(height: 80), // Space for bottom nav
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchHeader() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Search FAQs...",
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
        onChanged: (query) {
          // Implement search functionality
        },
      ),
    );
  }

  Widget _buildFAQCard(FAQItem faq, int index) {
    final isExpanded = _expandedIndex == index;
    
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 2,
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent, // Removes divider
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          title: Text(
            faq.question,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: isExpanded ? Theme.of(context).primaryColor : Colors.black,
            ),
          ),
          trailing: Icon(
            isExpanded ? Icons.remove_circle_outline : Icons.add_circle_outline,
            color: isExpanded ? Theme.of(context).primaryColor : Colors.grey,
          ),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Text(
                faq.answer,
                style: TextStyle(
                  color: Colors.grey[700],
                  height: 1.4,
                ),
              ),
            ),
          ],
          onExpansionChanged: (expanded) {
            setState(() {
              _expandedIndex = expanded ? index : null;
            });
          },
        ),
      ),
    );
  }
}

class FAQItem {
  final String question;
  final String answer;

  FAQItem({required this.question, required this.answer});
}