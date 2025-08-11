import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'create_ticket_page.dart';
import 'live_chat_page.dart';

class SupportPage extends StatefulWidget {
  @override
  _SupportPageState createState() => _SupportPageState();
}

class _SupportPageState extends State<SupportPage> {
  final List<SupportTicket> _tickets = [
    SupportTicket(
      id: '#TK-2023-12456',
      subject: 'Payment not processed',
      status: TicketStatus.inProgress,
      date: DateTime.now().subtract(Duration(days: 1))),
    SupportTicket(
      id: '#TK-2023-12455', 
      subject: 'Account verification issue',
      status: TicketStatus.resolved,
      date: DateTime.now().subtract(Duration(days: 3))),
    SupportTicket(
      id: '#TK-2023-12450',
      subject: 'Feature request - Dark mode',
      status: TicketStatus.open,
      date: DateTime.now().subtract(Duration(days: 5))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Support Tickets'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () => _navigateToCreateTicket(context),
          ),
        ],
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: _tickets.length,
        itemBuilder: (context, index) {
          return _buildTicketCard(_tickets[index]);
        },
      ),
    );
  }

  Widget _buildTicketCard(SupportTicket ticket) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ticket Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  ticket.id,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.blue[800]),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getStatusColor(ticket.status),
                    borderRadius: BorderRadius.circular(20)),
                  child: Text(
                    ticket.status.toString().split('.').last.toUpperCase(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 8),
            
            // Ticket Subject
            Text(
              ticket.subject,
              style: TextStyle(fontSize: 14),
            ),
            
            SizedBox(height: 12),
            
            // Ticket Footer
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  DateFormat('MMM dd, yyyy • hh:mm a').format(ticket.date),
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12),
                ),
                TextButton.icon(
                  icon: Icon(Icons.chat, size: 16),
                  label: Text('Chat'),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  ),
                  onPressed: () => _openChatForTicket(context, ticket.id),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(TicketStatus status) {
    switch (status) {
      case TicketStatus.open: return Colors.orange[400]!;
      case TicketStatus.inProgress: return Colors.blue[400]!;
      case TicketStatus.resolved: return Colors.green[400]!;
    }
  }

  void _navigateToCreateTicket(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CreateTicketPage()),
    );
  }

  void _openChatForTicket(BuildContext context, String ticketId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TicketChatPage(ticketId: ticketId),
      ),
    );
  }
}

enum TicketStatus { open, inProgress, resolved }

class SupportTicket {
  final String id;
  final String subject;
  final TicketStatus status;
  final DateTime date;

  SupportTicket({
    required this.id,
    required this.subject,
    required this.status,
    required this.date,
  });
}