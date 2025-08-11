import 'package:flutter/material.dart';
import 'login_page.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: const ClampingScrollPhysics(), // For better page swipe feel
        children: [
          _OnboardingPage(
            imagePath: "assets/images/golf1.png",
            title: "Precision Golf Analytics",
            description: "Get real-time data to improve your game",
            currentIndex: 0,
            totalPages: 3,
            pageController: _pageController,
          ),
          _OnboardingPage(
            imagePath: "assets/images/golf2.webp",
            title: "Swing Analysis",
            description: "Break down every aspect of your technique",
            currentIndex: 1,
            totalPages: 3,
            pageController: _pageController,
          ),
          _OnboardingPage(
            imagePath: "assets/images/golf3.webp",
            title: "Virtual Courses",
            description: "Play world-class courses from home",
            isLastPage: true,
            currentIndex: 2,
            totalPages: 3,
            pageController: _pageController,
          ),
        ],
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;
  final bool isLastPage;
  final int currentIndex;
  final int totalPages;
  final PageController pageController;

  const _OnboardingPage({
    required this.imagePath,
    required this.title,
    required this.description,
    this.isLastPage = false,
    required this.currentIndex,
    required this.totalPages,
    required this.pageController,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Stack(
      children: [
        // Improved background image with proper scaling
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(imagePath),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Colors.black.withOpacity(0.4),
                BlendMode.darken,
              ),
            ),
          ),
        ),

        // Content overlay
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                // Skip button (only show if not last page)
                if (!isLastPage)
                  Align(
                    alignment: Alignment.topRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const LoginPage()),
                        );
                      },
                      child: const Text(
                        "",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),

                // Spacer to push content down
                const Spacer(),

                // Main content
                Column(
                  children: [
                    // App logo
                    Image.asset(
                      "assets/images/app_icon.png",
                      width: 80,
                      height: 80,
                    ),
                    const SizedBox(height: 20),

                    // Title
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: size.width > 400 ? 32 : 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1.2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),

                    // Description
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey[300],
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 40),

                    // Page indicators
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(totalPages, (index) {
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: currentIndex == index
                                ? Colors.greenAccent
                                : Colors.white.withOpacity(0.4),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 40),

                    // Action button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.greenAccent[400],
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 5,
                        ),
                        onPressed: () {
                          if (isLastPage) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const LoginPage()),
                            );
                          } else {
                            // Go to next page using the controller
                            pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeIn,
                            );
                          }
                        },
                        child: Text(
                          isLastPage ? "GET STARTED" : "NEXT",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),

                    // Guest login option on last page
                    if (isLastPage)
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const LoginPage()),
                          );
                        },
                        child: Text(
                          "Continue as Guest",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[300],
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                  ],
                ),

                // Bottom spacing
                SizedBox(height: size.height * 0.1),
              ],
            ),
          ),
        ),
      ],
    );
  }
}