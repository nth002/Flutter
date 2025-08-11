import 'package:flutter/material.dart';
import 'ticket_model.dart';
import 'ticket_status_chip.dart';

class TicketList extends StatelessWidget {
  final List<SupportTicket> tickets = []; // Your ticket data

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: tickets.length,
      itemBuilder: (context, index) {
        final ticket = tickets[index];
        return Card(
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            title: Text(ticket.subject),
            subtitle: Text('Ticket ID: ${ticket.id}'),
            trailing: TicketStatusChip(status: ticket.status),
            onTap: () => _showTicketDetails(context, ticket),
          ),
        );
      },
    );
  }

  void _showTicketDetails(BuildContext context, SupportTicket ticket) {
    // Implement ticket details dialog/navigation
  }
}