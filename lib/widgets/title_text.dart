import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TitlesTextWidget extends StatelessWidget {
  const TitlesTextWidget({
    super.key,
    required this.label,
    this.fontSize = 24,
    this.color,
    this.maxLines,
  });

  final String label;
  final double fontSize;
  final Color? color;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      maxLines: maxLines,
      overflow: maxLines == null ? null : TextOverflow.ellipsis,
      style: GoogleFonts.cormorantGaramond(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w700,
        height: 1.1,
      ),
    );
  }
}