import 'package:flutter/material.dart';
import 'ticket_model.dart';

class TicketStatusChip extends StatelessWidget {
  final TicketStatus status;

  const TicketStatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        status.toString().split('.').last,
        style: TextStyle(color: Colors.white),
      ),
      backgroundColor: _getStatusColor(),
    );
  }

  Color _getStatusColor() {
    switch (status) {
      case TicketStatus.open:
        return Colors.orange;
      case TicketStatus.inProgress:
        return Colors.blue;
      case TicketStatus.resolved:
        return Colors.green;
    }
  }
}