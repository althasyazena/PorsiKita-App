
import 'package:flutter/material.dart';

import 'profile_identity_card.dart';
import 'profile_activity_card.dart';

class ProfileHeader extends StatelessWidget {
  final String name;
  final String email;
  final String phone;
  final ImageProvider? profileImage;
  final VoidCallback? onBack;
  final VoidCallback? onEdit;

  const ProfileHeader({
    super.key,
    this.name = 'Keonho Budiman',
    this.email = 'Budiman123@gmail.com',
    this.phone = '081237654987',
    this.profileImage,
    this.onBack,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          
          // BACKGROUND LANDSCAPE
          Positioned.fill(
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(17),
                bottomRight: Radius.circular(17),
              ),
              child: CustomPaint(
                painter: ProfileLandscapePainter(),
              ),
            ),
          ),

          // DECORATIVE LEAVES
          const Positioned(
            top: 25,
            left: 20,
            child: Icon(
              Icons.eco,
              color: Color(0xFF70B85D),
              size: 23,
            ),
          ),

          const Positioned(
            top: 34,
            right: 18,
            child: Icon(
              Icons.eco,
              color: Color(0xFF70B85D),
              size: 22,
            ),
          ),

          const Positioned(
            top: 20,
            right: 90,
            child: Icon(
              Icons.auto_awesome,
              color: Color(0xFF83C76B),
              size: 15,
            ),
          ),

          // BACK BUTTON AND TITLE
          Positioned(
            top: 28,
            left: 18,
            child: Row(
              children: [
                InkWell(
                  onTap: onBack ??
                      () => Navigator.maybePop(context),
                  borderRadius: BorderRadius.circular(20),
                  child: const Padding(
                    padding: EdgeInsets.all(3),
                    child: Icon(
                      Icons.arrow_back,
                      color: Color(0xFF263238),
                      size: 23,
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                const Text(
                  'Profilku',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF17211B),
                  ),
                ),
              ],
            ),
          ),

          // IDENTITY CARD
          Positioned(
            top: 95,
            left: 18,
            right: 18,
            child: ProfileIdentityCard(
              name: name,
              email: email,
              phone: phone,
              profileImage: profileImage,
              onEdit: onEdit,
            ),
          ),

          // ACTIVITY BANNER
          const Positioned(
            left: 18,
            right: 18,
            bottom: 0,
            child: ProfileActivityCard(),
          ),
        ],
      ),
    );
  }
}

// LANDSCAPE BACKGROUND PAINTER
class ProfileLandscapePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill;

    // Background gradient
    paint.shader = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFFEAF8DC),
        Color(0xFFD8F2C8),
        Color(0xFFC9EBAF),
      ],
    ).createShader(Offset.zero & size);

    canvas.drawRect(
      Offset.zero & size,
      paint,
    );

    paint.shader = null;

    // Clouds
    paint.color = Colors.white.withOpacity(0.75);

    canvas.drawCircle(
      Offset(size.width * 0.86, 80),
      13,
      paint,
    );

    canvas.drawCircle(
      Offset(size.width * 0.89, 78),
      10,
      paint,
    );

    canvas.drawOval(
      Rect.fromLTWH(
        size.width * 0.82,
        79,
        40,
        15,
      ),
      paint,
    );

    // Background hills
    paint.color = const Color(0xFFB8E38D);

    final backHill = Path()
      ..moveTo(0, size.height * 0.73)
      ..quadraticBezierTo(
        size.width * 0.22,
        size.height * 0.53,
        size.width * 0.47,
        size.height * 0.78,
      )
      ..quadraticBezierTo(
        size.width * 0.77,
        size.height * 0.55,
        size.width,
        size.height * 0.75,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(backHill, paint);

    // Front hills
    paint.color = const Color(0xFF73C75D);

    final frontHill = Path()
      ..moveTo(0, size.height * 0.84)
      ..quadraticBezierTo(
        size.width * 0.23,
        size.height * 0.70,
        size.width * 0.49,
        size.height * 0.88,
      )
      ..quadraticBezierTo(
        size.width * 0.76,
        size.height * 0.67,
        size.width,
        size.height * 0.84,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(frontHill, paint);

    // Darker green side leaves / bushes
    paint.color = const Color(0xFF43A84D);

    canvas.drawCircle(
      Offset(-8, size.height * 0.77),
      27,
      paint,
    );

    canvas.drawCircle(
      Offset(12, size.height * 0.88),
      20,
      paint,
    );

    canvas.drawCircle(
      Offset(size.width + 8, size.height * 0.79),
      27,
      paint,
    );

    canvas.drawCircle(
      Offset(size.width - 8, size.height * 0.89),
      19,
      paint,
    );

    // Small flowers
    _drawFlower(
      canvas,
      Offset(13, size.height * 0.88),
    );

    _drawFlower(
      canvas,
      Offset(size.width - 13, size.height * 0.87),
    );
  }

  void _drawFlower(Canvas canvas, Offset center) {
    final petalPaint = Paint()
      ..color = Colors.white;

    for (int i = 0; i < 5; i++) {
      canvas.save();

      canvas.translate(center.dx, center.dy);
      canvas.rotate(i * 1.256);

      canvas.drawOval(
        const Rect.fromLTWH(-3, -8, 6, 9),
        petalPaint,
      );

      canvas.restore();
    }

    canvas.drawCircle(
      center,
      2.5,
      Paint()..color = const Color(0xFFFFB327),
    );
  }

  @override
  bool shouldRepaint(
    covariant ProfileLandscapePainter oldDelegate,
  ) {
    return false;
  }
}
