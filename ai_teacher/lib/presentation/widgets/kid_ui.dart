import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/app_colors.dart';

class CartoonBackground extends StatelessWidget {
  const CartoonBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: AppColors.playground),
      child: Stack(
        children: [
          Positioned(top: 24, right: 24, child: _Sun()),
          Positioned(bottom: 0, left: 0, right: 0, child: _Hill()),
          child,
        ],
      ),
    );
  }
}

class _Sun extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      height: 72,
      decoration: const BoxDecoration(
        color: AppColors.sun,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: Color(0x66FFC857), blurRadius: 24)],
      ),
    );
  }
}

class _Hill extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        height: 90,
        decoration: const BoxDecoration(
          color: Color(0xAA7BC67E),
          borderRadius: BorderRadius.vertical(top: Radius.circular(80)),
        ),
      ),
    );
  }
}

class BigKidButton extends StatelessWidget {
  const BigKidButton({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(68),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 32),
          const SizedBox(width: 12),
          Flexible(
            child: Text(label, overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }
}

class SpeechBubble extends StatelessWidget {
  const SpeechBubble({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.sky, width: 3),
      ),
      child: Text(
        text,
        style: GoogleFonts.baloo2(fontSize: 22, height: 1.35),
      ),
    );
  }
}

class MascotHeader extends StatelessWidget {
  const MascotHeader({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 36,
          backgroundColor: AppColors.blossom,
          child: Text('🌱', style: TextStyle(fontSize: 36)),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: GoogleFonts.baloo2(fontSize: 28, fontWeight: FontWeight.w800)),
              Text(subtitle, style: GoogleFonts.baloo2(fontSize: 18)),
            ],
          ),
        ),
      ],
    );
  }
}
