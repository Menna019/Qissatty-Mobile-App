import 'package:flutter/material.dart';
import 'package:qissatty/Screens/homescreen.dart';

class WelcomeScreen extends StatelessWidget {
  final List<String> selectedInterests;

  const WelcomeScreen({
    super.key,
    required this.selectedInterests,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/welcome pic.png",
              fit: BoxFit.cover,
            ),
          ),

          Container(
            color: Colors.black.withOpacity(0.12),
          ),

          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 100),

                Center(
                  child: SizedBox(
                    width: 280,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: Colors.green,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            content: const Text(
                              '🎉مرحبًا بك في قِصَّتي',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'BalooBhaijaan2',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );

                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HomeScreen(
                              selectedInterests: selectedInterests,
                            ),
                          ),
                        );
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4FC3F7),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 15,
                        ),
                      ),

                      child: const Text(
                        "<<< هيا لنقرأ",
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: 'BalooBhaijaan2',
                          fontSize: 22,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}