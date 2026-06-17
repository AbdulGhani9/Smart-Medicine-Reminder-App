import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_medicine_reminder/services/auth_wrapper.dart';
import 'package:smart_medicine_reminder/utils/constants.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4), () {
      Get.offAll(() => AuthWrapper());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(color: Color(0xFF0883D8)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),

            const _SplashIcons(),

            const SizedBox(height: 32),

            const Text(
              'SMART MEDICINE',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 2.0,
              ),
            ),

            const _TitleDivider(),

            const Text(
              'REMINDER',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 2.0,
              ),
            ),

            const SizedBox(height: 14),

            const Text(
              'Your Health, On Time',
              style: TextStyle(
                fontSize: 15,
                color: Colors.white70,
                fontStyle: FontStyle.italic,
              ),
            ),

            const Spacer(),

            const CircularProgressIndicator(
              color: Colors.white70,
              strokeWidth: 2.5,
            ),

            const SizedBox(height: 12),

            const Text(
              'Loading...',
              style: TextStyle(
                color: Colors.white60,
                fontSize: 13,
                letterSpacing: 1.2,
              ),
            ),

            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}

class _SplashIcons extends StatelessWidget {
  const _SplashIcons();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      width: 160,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: 25,
            bottom: 35,
            child: Transform.rotate(angle: -0.5, child: const _PillIcon()),
          ),

          Positioned(
            right: 0,
            top: 10,
            child: Icon(
              Icons.notifications,
              color: Colors.amber.shade400,
              size: 72,
            ),
          ),
        ],
      ),
    );
  }
}

class _PillIcon extends StatelessWidget {
  const _PillIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 72,
      height: 36,
      child: CustomPaint(painter: _PillPainter()),
    );
  }
}

class _PillPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.height / 2;
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(radius));

    canvas.clipRRect(rrect);

    final redPaint = Paint()..color = const Color(0xFFD32F2F);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width / 2, size.height), redPaint);

    final whitePaint = Paint()..color = Colors.white;
    canvas.drawRect(
      Rect.fromLTWH(size.width / 2, 0, size.width / 2, size.height),
      whitePaint,
    );

    final linePaint = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 1.2;
    canvas.drawLine(
      Offset(size.width / 2, 0),
      Offset(size.width / 2, size.height),
      linePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TitleDivider extends StatelessWidget {
  const _TitleDivider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _dash(),
          _dash(),
          _dash(),
          const SizedBox(width: 6),
          _dash(),
          _dash(),
          _dash(),
        ],
      ),
    );
  }

  Widget _dash() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      width: 14,
      height: 1.5,
      color: Colors.white54,
    );
  }
}
