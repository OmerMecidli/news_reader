import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SourceBadge extends StatelessWidget {
  final String? sourceName;
  final Color? backgroundColor;
  final Color? textColor;

  const SourceBadge({
    super.key,
    required this.sourceName,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        sourceName?.toUpperCase() ?? 'NEWS',
        style: GoogleFonts.inter(
          color: textColor ?? Colors.black87,
          fontWeight: FontWeight.w700,
          fontSize: 10,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
