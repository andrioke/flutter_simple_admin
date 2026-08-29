import 'package:flutter/material.dart';

class MenuItem extends StatelessWidget {
  final String title;
  final String iconPath;
  final VoidCallback? onTap;

  const MenuItem({
    super.key,
    required this.title,
    required this.iconPath,
    this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            iconPath,
            width: 80,
            height: 80,
          ),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}