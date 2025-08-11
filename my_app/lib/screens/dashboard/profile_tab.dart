import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Scaffold(
     
      body: Column(
        children: [
          const SizedBox(height: 24),
          // Profile Image with shadow
          Center(
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 2,
                    offset: const Offset(0, 4))
                ],
              ),
              child: CircleAvatar(
                radius: 70,
                backgroundColor: theme.cardColor,
                child: CircleAvatar(
                  radius: 65,
                  backgroundImage: AssetImage('assets/images/ad1.png'),
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),

          // Details Card
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                child: ListView(
                  padding: const EdgeInsets.only(top: 16),
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _buildDetailRow(theme, Icons.person_outline, "Name", "Jagannath Bhanja"),
                    _buildDetailRow(theme, Icons.phone_android_outlined, "Number", "+91-9876543210"),
                    _buildDetailRow(theme, Icons.business_outlined, "Tenant", "IOP Technologies"),
                    _buildDetailRow(theme, Icons.calendar_today_outlined, "ESTD", "2019"),
                    const SizedBox(height: 17),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(ThemeData theme, IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(icon, size: 22, color: theme.primaryColor),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                      color: theme.textTheme.bodySmall?.color?.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Icon(Icons.chevron_right, 
                  size: 24, 
                  color: theme.textTheme.bodySmall?.color?.withOpacity(0.5)),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 40, top: 12),
            child: Divider(
              height: 1,
              thickness: 0.5,
              color: theme.dividerColor.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }
}