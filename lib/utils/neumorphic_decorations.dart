import 'package:flutter/material.dart';

// Ye ek universal reusable widget ban gaya hai.
// Ab tu poore app mein NeumorphicCard(child: Text("Hello")) use kar sakta hai.
class NeumorphicCard extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;

  const NeumorphicCard({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding ?? const EdgeInsets.all(20.0), // Default padding
      decoration: BoxDecoration(
        color: const Color(0xFFE0E5EC), // Base Neumorphic Color
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          // Top-Left Light Shadow (Glow)
          BoxShadow(
            color: Colors.white,
            offset: Offset(-5, -5),
            blurRadius: 15,
          ),
          // Bottom-Right Dark Shadow (Depth)
          BoxShadow(
            color: Color(0xFFA2B1C6),
            offset: Offset(5, 5),
            blurRadius: 15,
          ),
        ],
      ),
      child: child, // Jo bhi content tu iske andar daalega, wo yahan render hoga
    );
  }
}