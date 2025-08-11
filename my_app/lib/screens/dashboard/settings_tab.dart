import 'package:flutter/material.dart';
import '../../support/support_page.dart';  // Correct relative path

// If the file does not exist, create lib/screens/ticket_list.dart with the required content.

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 80), // Add padding for bottom nav
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Account Section
                  _buildSectionHeader('Account Settings'),
                  _buildSettingItem(
                    Icons.person,
                    'Update Profile',
                    onTap: () => _navigateTo(context, '/update-profile'),
                  ),
                  _buildSettingItem(
                    Icons.lock,
                    'Change Password',
                    onTap: () => _navigateTo(context, '/change-password'),
                  ),
                  const Divider(thickness: 1),
                  const SizedBox(height: 8),
                  
                  // Support Section
                  _buildSectionHeader('Support'),
                  _buildSettingItem(
                    Icons.help,
                    'Raise a Ticket',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SupportPage()), // Direct navigation
                    ),
                  ),
                  _buildSettingItem(
                    Icons.help_outline,
                    'FAQ',
                    onTap: () => _navigateTo(context, '/faq'),
                  ),
                  _buildSettingItem(
                    Icons.mail,
                    'Contact Us',
                    onTap: () => _navigateTo(context, '/contact-us'),
                  ),
                  const Divider(thickness: 1),
                  const SizedBox(height: 8),
                  
                  // About Section
                  _buildSectionHeader('About'),
                  _buildSettingItem(
                    Icons.info,
                    'About Us',
                    onTap: () => _navigateTo(context, '/about-us'),
                  ),
                  _buildSettingItem(
                    Icons.emoji_events,
                    'Our Achievements',
                    onTap: () => _navigateTo(context, '/achievements'),
                  ),
                  _buildSettingItem(
                    Icons.assignment,
                    'Terms and Conditions',
                    onTap: () => _navigateTo(context, '/terms'),
                  ),
                  _buildSettingItem(
                    Icons.security,
                    'Privacy Policy',
                    onTap: () => _navigateTo(context, '/privacy'),
                  ),
                  const Divider(thickness: 1),
                  const SizedBox(height: 8),
                  
                  // Actions Section
                  _buildSectionHeader('Actions'),
                  _buildSettingItem(
                    Icons.exit_to_app,
                    'Logout',
                    color: Colors.red,
                    onTap: () => _showLogoutDialog(context),
                  ),
                  const SizedBox(height: 20), // Extra space at bottom
                ],
              ),
            ),
          ),
          
          // Positioned bottom navigation
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, -1),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildBottomNavItem(Icons.home, 'Home', context, '/home'),
                  _buildBottomNavItem(Icons.search, 'Search', context, '/search'),
                  _buildBottomNavItem(Icons.settings, 'Settings', context, '/settings'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavItem(IconData icon, String label, BuildContext context, String route) {
    return InkWell(
      onTap: () => Navigator.pushReplacementNamed(context, route),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 24),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          color: Colors.grey[600],
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildSettingItem(
    IconData icon,
    String title, {
    Color color = Colors.black87,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: color),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: color == Colors.red 
          ? null 
          : const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
    );
  }

  void _navigateTo(BuildContext context, String route) {
    Navigator.pushNamed(context, route);
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
               Navigator.pushNamedAndRemoveUntil(
                context, 
                '/landing', // Replace with your actual landing page route
                (Route<dynamic> route) => false
              );
            },
            child: const Text(
              'Logout',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}