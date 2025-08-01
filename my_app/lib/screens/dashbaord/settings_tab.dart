import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSettingItem("🔐 Privacy Policy", onTap: () {
              // Navigate or show dialog
            }),
            _buildSettingItem("📜 Terms and Conditions", onTap: () {
              // Navigate or show dialog
            }),
            Spacer(),
            Divider(thickness: 1, color: Colors.grey[300]),
            _buildSettingItem("🚪 Logout", onTap: () {
              // Logout logic
            }, color: Colors.red),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem(String title, {VoidCallback? onTap, Color? color}) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14.0),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            color: color ?? Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
