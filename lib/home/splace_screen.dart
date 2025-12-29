import 'package:conceptnest/home/home_screen.dart';
import 'package:conceptnest/home/main_secreen.dart';
import 'package:conceptnest/home/widgets/wave_clipper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashWaveScreen extends StatefulWidget {
  const SplashWaveScreen({super.key});

  @override
  State<SplashWaveScreen> createState() => _SplashWaveScreenState();
}

class _SplashWaveScreenState extends State<SplashWaveScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> waveAnimation;
  late Animation<double> textFadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    // Wave moves up
    waveAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    // Icon + Text fade in
    textFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 1.0, curve: Curves.easeIn),
      ),
    );

    _controller.forward();

    Future.delayed(const Duration(seconds: 4), () {
      Get.to(() => MainSecreen());
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // ICON + TEXT
          AnimatedBuilder(
            animation: textFadeAnimation,
            builder: (context, child) {
              return Opacity(
                opacity: textFadeAnimation.value,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(
                        Icons.flutter_dash,
                        size: 90,
                        color: Colors.deepPurple,
                      ),
                      SizedBox(height: 12),
                      Text(
                        "Welcome",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          // WAVE ANIMATION
          AnimatedBuilder(
            animation: waveAnimation,
            builder: (context, child) {
              return ClipPath(
                clipper: WaveClipper(waveAnimation.value),
                child: Container(color: const Color(0xFF5B2DA3)),
              );
            },
          ),
        ],
      ),
    );
  }
}
