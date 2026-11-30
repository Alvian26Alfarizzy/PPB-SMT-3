import 'package:flutter/material.dart';

/// Circular profile avatar backed by [AssetImage] with an icon fallback.
class ProfileAvatar extends StatelessWidget {
  final String assetPath;
  final double radius;

  const ProfileAvatar({
    super.key,
    required this.assetPath,
    this.radius = 42,
  });

  @override
  Widget build(BuildContext context) {
    final double diameter = radius * 2;
    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.white,
      child: ClipOval(
        child: Image(
          image: AssetImage(assetPath),
          width: diameter,
          height: diameter,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Icon(
              Icons.person,
              size: radius * 1.3,
              color: const Color(0xFF0866E8),
            );
          },
        ),
      ),
    );
  }
}
