import 'package:flutter/material.dart';
import 'screens/landing_page.dart';
import 'screens/dashboard/profile_update_page.dart';
import 'screens/dashboard/change_password.dart';
import 'screens/dashboard/faq.dart';
import 'screens/dashboard/contact_us.dart';
import 'screens/dashboard/about_us.dart';
import 'screens/dashboard/our_achivements.dart';
import 'screens/dashboard/terms.dart';
import 'screens/dashboard/privacy.dart';
import 'support/ticket_list.dart';




void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Flutter App',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      debugShowCheckedModeBanner: false,
      home: const LandingPage (),
      routes: {
        '/landing': (context) => LandingPage(),
        '/support': (context) => TicketList(),
        '/update-profile': (context) => ProfileUpdatePage(),
        '/change-password': (context) => ChangePasswordPage(),
        '/faq': (context) => FAQPage(),
        '/contact-us': (context) => ContactUsPage(),
        '/about-us': (context) => AboutUsPage(),
        '/achievements': (context) => AchievementsPage(),
        '/terms': (context) => TermsConditionsPage (),
        '/privacy': (context) => PrivacyPolicyPage  (),
        // Add all your other routes here
      },
    );
  }
}
