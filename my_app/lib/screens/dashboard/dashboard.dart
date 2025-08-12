import 'package:flutter/material.dart';
import 'golf_stats_page.dart';
import 'home_tab.dart';
import 'profile_tab.dart';
import 'settings_tab.dart';
import 'notifications.dart';
import 'customer_list_page.dart';
import 'hardware_list_page.dart';
import 'simulator_list.dart';
import 'game_video_list_page.dart';
import '../../support/support_page.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
    const DashboardContent(),
    ProfilePage(),
    GolfStatsPage(),
    SettingsPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      extendBody: true,
      appBar: AppBar(title: const Text(
        "OneSwing",
        style: TextStyle(
          fontSize: 15, // added font size
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false, // left align title
      titleSpacing: 16,   // space from left edge
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.greenAccent.withOpacity(0.2),
              Colors.transparent,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(Icons.notifications, color: Colors.greenAccent[400]),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const NotificationsPage ()),
            );
          },
        ),
      ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/220389.jpg"),
            fit: BoxFit.cover,
            opacity: 0.15,
          ),
        ),
        child: _widgetOptions[_selectedIndex],
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: Colors.black.withOpacity(0.7),
          border: Border.all(
            color: Colors.greenAccent.withOpacity(0.2),
            width: 0.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: BottomNavigationBar(
            items: [
              BottomNavigationBarItem(
                icon: const Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home, color: Colors.greenAccent[400]),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person, color: Colors.greenAccent[400]),
                label: 'Profile',
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.analytics_outlined),
                activeIcon: Icon(Icons.analytics, color: Colors.greenAccent[400]),
                label: 'Stats',
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.golf_course_outlined),
                activeIcon: Icon(Icons.golf_course, color: Colors.greenAccent[400]),
                label: 'Settings',
              ),
              
              
            ],
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            backgroundColor: Colors.transparent,
            elevation: 0,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.greenAccent[400],
            unselectedItemColor: Colors.grey[400],
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
            showUnselectedLabels: true,
          ),
        ),
      ),
    );
  }
}

class DashboardContent extends StatelessWidget {
  const DashboardContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Banner
          Container(
            height: 160,
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.greenAccent.withOpacity(0.3),
                  Colors.blueAccent.withOpacity(0.3),
                ],
              ),
              image: DecorationImage(
                image: AssetImage("assets/images/gold-bg.jpg"),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.4),
                  BlendMode.darken,
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    "Welcome Back,",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[300],
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Ready for Your Next Round?",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Quick Access Title
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              "QUICK ACCESS",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.greenAccent[400],
                letterSpacing: 1.5,
              ),
            ),
          ),

          // Cubes Grid
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: List.generate(6, (index) {
              final List<IconData> icons = [
                Icons.golf_course,      // Simulator
                Icons.memory,           // Hardware
                Icons.people,           // Customer
                Icons.videogame_asset,  // Game Replay
                Icons.settings,         // Settings
                Icons.help_outline,     // Support
              ];

              final List<String> labels = [
                "Simulator",
                "Hardware",
                "Customer",
                "Game Replay",
                "Settings",
                "Support",
              ];

              final List<Color> colors = [
                Colors.greenAccent[400]!,
                Colors.blueAccent[400]!,
                Colors.purpleAccent[400]!,
                Colors.orangeAccent[400]!,
                Colors.redAccent[400]!,
                Colors.tealAccent[400]!,
              ];

              return GestureDetector(
                onTap: () {
                  switch(index) {
                    case 0: // Simulator
                      Navigator.push(context, MaterialPageRoute(
                          builder: (context) => const SimulatorListPage()
                      ));
                      break;
                    case 1: // Hardware
                      Navigator.push(context, MaterialPageRoute(
                          builder: (context) => const HardwareListPage() // Create this page
                      ));
                      break;
                    case 2: // Customer
                      Navigator.push(context, MaterialPageRoute(
                          builder: (context) => const CustomerListPage() // Create this page
                      ));
                      break;
                    case 3: // Game Replay
                      Navigator.push(context, MaterialPageRoute(
                          builder: (context) => const GameVideoListPage() // Create this page
                      ));
                      break;
                    case 4: // Settings
                      Navigator.push(context, MaterialPageRoute(
                          builder: (context) => SettingsPage()
                      ));
                      break;
                    case 5: // Support
                      Navigator.push(context, MaterialPageRoute(
                          builder: (context) => SupportPage() // Create this page
                      ));
                      break;
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey[850],
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 6,
                        offset: const Offset(2, 2),
                      ),
                    ],
                    border: Border.all(
                      color: colors[index].withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        icons[index],
                        size: 30,
                        color: colors[index],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        labels[index],
                        style: TextStyle(
                          color: Colors.grey[300],
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),

          // Recent Activity Title
          Padding(
            padding: const EdgeInsets.only(top: 0, bottom: 0),
            child: Text(
              "RECENT ACTIVITY",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.greenAccent[400],
                letterSpacing: 1.5,
              ),
            ),
          ),

          // Recent Activity Cards
          ...List.generate(3, (index) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey[850],
                border: Border.all(
                  color: Colors.grey[800]!,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.greenAccent.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.golf_course,
                      color: Colors.greenAccent[400],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          index == 0
                              ? "Pebble Beach - 78 Score"
                              : index == 1
                                  ? "Swing Analysis Completed"
                                  : "New Personal Best",
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "${index + 1} day${index == 0 ? '' : 's'} ago",
                          style: TextStyle(
                            color: Colors.grey[500],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: Colors.grey[500],
                  ),
                ],
              ),
            );
          }),

          const SizedBox(height: 80), // Space for bottom nav
        ],
      ),
    );
  }
}