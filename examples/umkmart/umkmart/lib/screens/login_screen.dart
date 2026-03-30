import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),
                // Logo UMKMart
                Center(
                  child: CustomPaint(
                    size: const Size(280, 80),
                    painter: UMKMartLogoPainter(),
                  ),
                ),
                const SizedBox(height: 40),
                // Email Field
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    hintText: 'Masukkan email Anda',
                    prefixIcon: const Icon(Icons.email_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF4CAF50),
                        width: 2,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email tidak boleh kosong';
                    }
                    // Regex untuk validasi format email yang benar
                    final emailRegex = RegExp(
                      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                    );
                    if (!emailRegex.hasMatch(value)) {
                      return 'Format email tidak valid';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                // Password Field
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'Masukkan password Anda',
                    prefixIcon: const Icon(Icons.lock_outlined),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF4CAF50),
                        width: 2,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password tidak boleh kosong';
                    }
                    if (value.length < 8) {
                      return 'Password minimal 8 karakter';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                // Forgot Password
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Fitur reset password akan segera hadir'),
                          backgroundColor: Color(0xFF4CAF50),
                        ),
                      );
                    },
                    child: const Text(
                      'Lupa Password?',
                      style: TextStyle(color: Color(0xFF4CAF50)),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // Login Button
                ElevatedButton(
                  onPressed: _login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4CAF50),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Masuk',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // Divider
                Row(
                  children: [
                    Expanded(child: Divider(color: Colors.grey.shade300)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'atau',
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ),
                    Expanded(child: Divider(color: Colors.grey.shade300)),
                  ],
                ),
                const SizedBox(height: 24),
                // Register Button
                OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const RegisterScreen()),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF4CAF50),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: const BorderSide(color: Color(0xFF4CAF50)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Daftar Akun Baru',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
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
    textPainter.paint(canvas, Offset(size.width * 0.28, size.height * 0.28));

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
    textPainter3.paint(canvas, Offset(size.width * 0.28, size.height * 0.78));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
