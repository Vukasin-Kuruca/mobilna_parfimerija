import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobilna_parfimerija/consts/app_colors.dart';

class PillChip extends StatelessWidget {
  const PillChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.babyBlue : Colors.transparent,
      shape: StadiumBorder(
        side: BorderSide(
          color: selected
              ? AppColors.babyBlue
              : AppColors.cream.withOpacity(0.45),
        ),
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          child: Text(
            label,
            style: GoogleFonts.jost(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: selected ? AppColors.ink : AppColors.cream,
            ),
          ),
        ),
      ),
    );
  }
}