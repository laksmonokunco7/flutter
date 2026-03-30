import 'package:flutter/material.dart';
import 'dart:async';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutBack),
      ),
    );

    _controller.forward();

    // Navigate to home screen after 3 seconds
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      }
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
      body: SafeArea(
        child: Center(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Opacity(
                opacity: _fadeAnimation.value,
                child: Transform.scale(
                  scale: _scaleAnimation.value,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo
                      CustomPaint(
                        size: const Size(260, 80),
                        painter: UMKMartLogoPainter(),
                      ),
                      const SizedBox(height: 40),
                      // Loading indicator
                      const SizedBox(
                        width: 40,
                        height: 40,
                        child: CircularProgressIndicator(
                          strokeWidth: 3,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Color(0xFF2ECC71),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Memuat...',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class UMKMartLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Canopy top (rounded rectangle)
    final canopyTopPaint = Paint()
      ..color = const Color(0xFF673AB7)
      ..style = PaintingStyle.fill;
    
    final canopyTop = RRect.fromRectAndRadius(
      Rect.fromLTWH(size.width * 0.02, size.height * 0.05, size.width * 0.22, size.height * 0.08),
      const Radius.circular(8),
    );
    canvas.drawRRect(canopyTop, canopyTopPaint);
    
    // Small dot on canopy
    final dotPaint = Paint()..color = const Color(0xFFB39DDB)..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(size.width * 0.05, size.height * 0.09), size.width * 0.008, dotPaint);
    
    // Canopy stripes (5 stripes alternating purple and orange)
    final stripeWidth = size.width * 0.044;
    final stripeHeight = size.height * 0.18;
    final startY = size.height * 0.13;
    
    // Purple stripe 1
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.02, startY, stripeWidth, stripeHeight),
      Paint()..color = const Color(0xFF9575CD),
    );
    // Orange stripe 1
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.064, startY, stripeWidth, stripeHeight),
      Paint()..color = const Color(0xFFFF8A65),
    );
    // Purple stripe 2
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.108, startY, stripeWidth, stripeHeight),
      Paint()..color = const Color(0xFF7E57C2),
    );
    // Orange stripe 2
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.152, startY, stripeWidth, stripeHeight),
      Paint()..color = const Color(0xFFFF9966),
    );
    // Purple stripe 3
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.196, startY, stripeWidth, stripeHeight),
      Paint()..color = const Color(0xFF7E57C2),
    );
    
    // Scallops under canopy (decorative semicircles)
    final scallopPaint = Paint()..style = PaintingStyle.fill;
    final scallopY = size.height * 0.31;
    final scallopRadius = size.width * 0.022;
    
    scallopPaint.color = const Color(0xFF7E57C2);
    canvas.drawCircle(Offset(size.width * 0.042, scallopY), scallopRadius, scallopPaint);
    
    scallopPaint.color = const Color(0xFFFF8A65);
    canvas.drawCircle(Offset(size.width * 0.086, scallopY), scallopRadius, scallopPaint);
    
    scallopPaint.color = const Color(0xFF7E57C2);
    canvas.drawCircle(Offset(size.width * 0.13, scallopY), scallopRadius, scallopPaint);
    
    scallopPaint.color = const Color(0xFFFF8A65);
    canvas.drawCircle(Offset(size.width * 0.174, scallopY), scallopRadius, scallopPaint);
    
    scallopPaint.color = const Color(0xFF7E57C2);
    canvas.drawCircle(Offset(size.width * 0.218, scallopY), scallopRadius, scallopPaint);
    
    // Store counter/body (purple rounded rectangle)
    final counterPaint = Paint()
      ..color = const Color(0xFF673AB7)
      ..style = PaintingStyle.fill;
    
    final counter = RRect.fromRectAndRadius(
      Rect.fromLTWH(size.width * 0.03, size.height * 0.63, size.width * 0.2, size.height * 0.1),
      const Radius.circular(6),
    );
    canvas.drawRRect(counter, counterPaint);
    
    // Counter detail (lighter purple)
    final counterDetailPaint = Paint()
      ..color = const Color(0xFF9575CD)
      ..style = PaintingStyle.fill;
    
    final counterDetail = RRect.fromRectAndRadius(
      Rect.fromLTWH(size.width * 0.03, size.height * 0.63, size.width * 0.2, size.height * 0.04),
      const Radius.circular(6),
    );
    canvas.drawRRect(counterDetail, counterDetailPaint);
    
    // Shopping basket (orange)
    final basketPaint = Paint()
      ..color = const Color(0xFFFF9800)
      ..style = PaintingStyle.fill;
    
    // Basket trapezoid
    final basketPath = Path();
    basketPath.moveTo(size.width * 0.075, size.height * 0.45);
    basketPath.lineTo(size.width * 0.065, size.height * 0.58);
    basketPath.lineTo(size.width * 0.195, size.height * 0.58);
    basketPath.lineTo(size.width * 0.185, size.height * 0.45);
    basketPath.close();
    canvas.drawPath(basketPath, basketPaint);
    
    // Basket handle lines (white vertical bars)
    final handlePaint = Paint()
      ..color = Colors.white
      ..strokeWidth = size.width * 0.008
      ..style = PaintingStyle.stroke;
    
    for (int i = 0; i < 6; i++) {
      final x = size.width * (0.085 + i * 0.02);
      canvas.drawLine(
        Offset(x, size.height * 0.48),
        Offset(x, size.height * 0.55),
        handlePaint,
      );
    }
    
    // Shopping items in basket (colorful boxes)
    final itemSize = size.width * 0.025;
    
    // Orange box
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.09, size.height * 0.38, itemSize, itemSize),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFFFF9800),
    );
    
    // Purple box
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.125, size.height * 0.35, itemSize, itemSize),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFF9575CD),
    );
    
    // Orange box 2
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.16, size.height * 0.38, itemSize, itemSize),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFFFF8A65),
    );

    // Draw text "UMKMart"
    final textPainter = TextPainter(
      text: const TextSpan(
        children: [
          TextSpan(
            text: 'UMKM',
            style: TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.bold,
              color: Color(0xFF673AB7),
              fontFamily: 'sans-serif',
              letterSpacing: -1,
            ),
          ),
          TextSpan(
            text: 'Mart',
            style: TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.bold,
              color: Color(0xFFFF9800),
              fontFamily: 'sans-serif',
              letterSpacing: -1,
            ),
          ),
        ],
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(canvas, Offset(size.width * 0.33, size.height * 0.28));

    // Draw tagline
    final textPainter3 = TextPainter(
      text: const TextSpan(
        text: 'Pasar Digital Produk Lokal',
        style: TextStyle(
          fontSize: 11,
          color: Color(0xFF7F8C8D),
          fontFamily: 'sans-serif',
          letterSpacing: 0.3,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter3.layout();
    textPainter3.paint(canvas, Offset(size.width * 0.34, size.height * 0.78));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
