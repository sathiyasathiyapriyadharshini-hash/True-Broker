import 'package:flutter/material.dart';
import 'dart:math' as math;

class BottomBarCustomPainter extends CustomPainter {
  final double notchDepth = 27.0;
  final double notchWidth = 110.0;
  final double borderRadius = 10.0;

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = const Color(0xFF742B88)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    Path path = Path();
    double w = size.width;
    double h = size.height;
    double centerX = w / 2;

    path.moveTo(0, h);
    path.lineTo(0, borderRadius);
    path.quadraticBezierTo(0, 0, borderRadius, 0);
    path.lineTo(centerX - notchWidth / 2, 0);

 path.cubicTo(
      centerX - notchWidth / 2 + 15, 0,
      centerX - 35, notchDepth * 0.8,
      centerX - 23, notchDepth,
    );

 path.arcToPoint(
      Offset(centerX + 26, notchDepth),
      radius: Radius.circular(notchWidth / 2 - 20),
      clockwise: false,
    );

  path.cubicTo(
      centerX + 45, notchDepth * 0.6,
      centerX + notchWidth / 2 - 15, 0,
      centerX + notchWidth / 2 + 15, 0,
    );


    path.lineTo(w - borderRadius, 0);
    path.quadraticBezierTo(w, 0, w, borderRadius);
    path.lineTo(w, h);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class SmartBottomBar extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const SmartBottomBar({
    required this.currentIndex,
    required this.onTap,
    Key? key,
  }) : super(key: key);

  @override
  State<SmartBottomBar> createState() => _SmartBottomBarState();
}

class _SmartBottomBarState extends State<SmartBottomBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  @override
Widget build(BuildContext context) {
  final screenW = MediaQuery.of(context).size.width;
  final screenH = MediaQuery.of(context).size.height;

  final double barHeight = screenH * 0.095; 
  final double centerBtnSize = screenW * 0.18;
  final double iconSize = screenW * 0.065;

  return Stack(
    clipBehavior: Clip.none,
    alignment: Alignment.bottomCenter,
    children: [
      SizedBox(
        height: barHeight,
        child: Stack(
          children: [
            CustomPaint(
              size: Size(screenW, barHeight),
              painter: BottomBarCustomPainter(),
            ),
            SizedBox(
              height: barHeight,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(
                      icon: 'HB.png',
                      label: 'Home',
                      index: 0,
                      size: iconSize,
                      textSize: 16),

                  _buildNavItem(
                      icon: 'CB.png',
                      label: 'Categories',
                      index: 1,
                      size: iconSize,
                      textSize: 14),

                  SizedBox(width: screenW * 0.18),

                  _buildNavItem(
                      icon: 'MB.png',
                      label: 'Message',
                      index: 3,
                      size: iconSize,
                      textSize: 14),

                  _buildNavItem(
                      icon: 'Coins.png',
                      label: 'Coins',
                      index: 4,
                      size: iconSize,
                      textSize: 14),
                ],
              ),
            ),
          ],
        ),
      ),

      // ⭐ CENTER BUTTON + TBshorts label
      Positioned(
        top: -centerBtnSize * 0.55, // center button stays where it is
        left: (screenW / 2) - (centerBtnSize / 2),
        child: GestureDetector(
          onTap: () => widget.onTap(2),
          child: Column(
            children: [
              // CENTER BUTTON
              Container(
                width: centerBtnSize,
                height: centerBtnSize,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF742B88),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 15,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Center(
                  child: Container(
                    width: centerBtnSize * 0.45,
                    height: centerBtnSize * 0.45,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.play_arrow_rounded,
                        color: Color(0xFF742B88),
                        size: centerBtnSize * 0.32,
                      ),
                    ),
                  ),
                ),
              ),

              // ⭐ Push ONLY the text downward
              SizedBox(height: iconSize * 0.90),

              Text(
                "TBshorts",
                style: TextStyle(
                  color: widget.currentIndex == 2
                      ? Colors.white
                      : Colors.white60,
                  fontSize: (iconSize * 0.65).clamp(10, 13),
                  fontWeight: widget.currentIndex == 2
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

Widget _buildNavItem({
  required String icon,
  required String label,
  required int index,
  required double size,
  required double textSize,
}) {
  bool isSelected = widget.currentIndex == index;

  return GestureDetector(
    onTap: () => widget.onTap(index),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedContainer(
          duration: Duration(milliseconds: 250),
          padding: EdgeInsets.all(size * 0.28),
          decoration: BoxDecoration(
            color: isSelected
                ? Colors.white.withOpacity(0.18)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(size * 0.55),
          ),
          child: Image.asset(
            "assets/icons/$icon",
            width: size,
            height: size,
            color: isSelected ? Colors.white : Colors.white60,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white60,
            fontSize: textSize, // ⭐ text size now applied correctly
            fontWeight:
                isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    ),
  );
}

}