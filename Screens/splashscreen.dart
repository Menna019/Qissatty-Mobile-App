import 'dart:math';
import 'package:flutter/material.dart';
import 'package:qissatty/Screens/signupscreen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController mainController;
  late AnimationController floatingController;

  late Animation<double> scaleAnimation;
  late Animation<double> opacityAnimation;
  late Animation<double> floatAnimation;

  @override
  void initState() {
    super.initState();

    mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    floatingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    scaleAnimation = Tween<double>(
      begin: 0.3,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: mainController,
        curve: Curves.elasticOut,
      ),
    );

    opacityAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: mainController,
        curve: Curves.easeIn,
      ),
    );

    floatAnimation = Tween<double>(
      begin: -10,
      end: 10,
    ).animate(
      CurvedAnimation(
        parent: floatingController,
        curve: Curves.easeInOut,
      ),
    );

    mainController.forward();

    Future.delayed(const Duration(seconds: 8), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>  SignUpScreen(),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    mainController.dispose();
    floatingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff4FC3F7),
      body: Stack(
        children: [
          ...List.generate(
            18,
            (index) => AnimatedBubble(index: index),
          ),

          Center(
            child: AnimatedBuilder(
              animation: Listenable.merge([
                mainController,
                floatingController,
              ]),
              builder: (context, child) {
                return Opacity(
                  opacity: opacityAnimation.value,
                  child: Transform.translate(
                    offset: Offset(0, floatAnimation.value),
                    child: Transform.scale(
                      scale: scaleAnimation.value,
                      child: child,
                    ),
                  ),
                );
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text(
                    "قِصَّتي",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 54,
                      fontWeight: FontWeight.bold,
                     fontFamily: 'PlaypenSansArabic',
                      letterSpacing: 1,
                      shadows: [
                        Shadow(
                          color: Colors.white24,
                          blurRadius: 25,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 14),
                  Text(
                    "قِصَّتِي… عالم يُحكى",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AnimatedBubble extends StatefulWidget {
  final int index;

  const AnimatedBubble({super.key, required this.index});

  @override
  State<AnimatedBubble> createState() => _AnimatedBubbleState();
}

class _AnimatedBubbleState extends State<AnimatedBubble>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  final random = Random();

  late double size;
  late double left;

  @override
  void initState() {
    super.initState();

    size = random.nextDouble() * 30 + 10;
    left = random.nextDouble() * 400;

    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: random.nextInt(5) + 4),
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Positioned(
          bottom: (controller.value * height) - 120,
          left: left,
          child: Opacity(
            opacity: 0.18,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                // ignore: deprecated_member_use
                color: Colors.white.withOpacity(0.7),
                shape: BoxShape.circle,
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}