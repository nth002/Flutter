import 'package:flutter/material.dart';

class CreateTicketPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Create New Ticket')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Subject',
                border: OutlineInputBorder()),
            ),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
                hintText: 'Describe your issue in detail'),
              maxLines: 5,
            ),
            Spacer(),
            ElevatedButton(
              child: Text('Submit Ticket'),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50)),
              onPressed: () {
                // Handle ticket submission
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}