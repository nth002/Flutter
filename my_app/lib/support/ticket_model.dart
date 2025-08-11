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

class ChatMessage {
  final String text;
  final bool isMe;
  final DateTime time;

  ChatMessage({
    required this.text,
    required this.isMe,
    required this.time,
  });
}