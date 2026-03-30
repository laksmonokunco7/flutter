import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Tentang UMKMart'),
        backgroundColor: const Color(0xFF4CAF50),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            // Logo
            CustomPaint(
              size: const Size(300, 90),
              painter: UMKMartLogoPainter(),
            ),
            const SizedBox(height: 40),
            // Version
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF2ECC71).withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Versi 1.0.0',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF2ECC71),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 32),
            // Description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const Text(
                    'Platform marketplace yang menghubungkan pelaku UMKM dengan konsumen di seluruh Indonesia.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Color(0xFF2C3E50),
                    ),
                  ),
                  const SizedBox(height: 32),
                  _buildInfoCard(
                    icon: Icons.rocket_launch,
                    title: 'Misi Kami',
                    description: 'Memberdayakan UMKM lokal dengan teknologi digital untuk mencapai pasar yang lebih luas.',
                    color: Colors.orange,
                  ),
                  const SizedBox(height: 16),
                  _buildInfoCard(
                    icon: Icons.star,
                    title: 'Visi Kami',
                    description: 'Menjadi platform pilihan utama untuk produk UMKM berkualitas di Indonesia.',
                    color: Colors.amber,
                  ),
                  const SizedBox(height: 16),
                  _buildInfoCard(
                    icon: Icons.handshake,
                    title: 'Nilai Kami',
                    description: 'Transparansi, kualitas, dan dukungan berkelanjutan untuk pelaku UMKM.',
                    color: const Color(0xFF2ECC71),
                  ),
                  const SizedBox(height: 32),
                  const Divider(),
                  const SizedBox(height: 24),
                  // Features
                  const Text(
                    'Fitur Unggulan',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2C3E50),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildFeatureItem(Icons.store, 'Kelola Toko Online'),
                  _buildFeatureItem(Icons.inventory, 'Manajemen Produk'),
                  _buildFeatureItem(Icons.analytics, 'Statistik Penjualan'),
                  _buildFeatureItem(Icons.shopping_cart, 'Sistem Pembayaran Aman'),
                  _buildFeatureItem(Icons.local_shipping, 'Integrasi Pengiriman'),
                  _buildFeatureItem(Icons.chat, 'Chat dengan Pembeli'),
                  const SizedBox(height: 32),
                  const Divider(),
                  const SizedBox(height: 24),
                  // Contact
                  const Text(
                    'Hubungi Kami',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2C3E50),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildContactItem(Icons.email, 'support@umkmmart.com'),
                  _buildContactItem(Icons.phone, '0800-1234-5678'),
                  _buildContactItem(Icons.language, 'www.umkmmart.com'),
                  const SizedBox(height: 32),
                  // Social Media
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildSocialIcon(Icons.facebook, Colors.blue.shade700),
                      const SizedBox(width: 16),
                      _buildSocialIcon(Icons.camera_alt, Colors.pink),
                      const SizedBox(width: 16),
                      _buildSocialIcon(Icons.send, Colors.blue),
                      const SizedBox(width: 16),
                      _buildSocialIcon(Icons.play_arrow, Colors.red),
                    ],
                  ),
                  const SizedBox(height: 32),
                  // Copyright
                  Text(
                    '© 2026 UMKMart. All rights reserved.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Dibuat dengan ❤️ untuk UMKM Indonesia',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: Color(0xFF2C3E50),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF2ECC71).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF2ECC71),
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF2C3E50),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF2ECC71), size: 20),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF2C3E50),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 24),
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
              fontSize: 44,
              fontWeight: FontWeight.bold,
              color: Color(0xFF673AB7),
              fontFamily: 'sans-serif',
              letterSpacing: -1,
            ),
          ),
          TextSpan(
            text: 'Mart',
            style: TextStyle(
              fontSize: 44,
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
          fontSize: 13,
          color: Color(0xFF7F8C8D),
          fontFamily: 'sans-serif',
          letterSpacing: 0.5,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter3.layout();
    textPainter3.paint(canvas, Offset(size.width * 0.29, size.height * 0.76));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
