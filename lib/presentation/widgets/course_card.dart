import 'package:flutter/material.dart';

class CourseCard extends StatelessWidget {
  final String title;
  final String lessons;
  final Color color;
  final IconData icon;
  final VoidCallback? onTap;
  final double width;

  const CourseCard({
    super.key,
    required this.title,
    required this.lessons,
    required this.color,
    required this.icon,
    this.onTap,
    this.width = 200,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 36),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(lessons, style: const TextStyle(color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}
