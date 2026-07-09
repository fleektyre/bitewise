import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

class AppTypography {
  static TextTheme get theme => GoogleFonts.interTextTheme().copyWith(
    displayLarge: GoogleFonts.inter(
      fontSize: 32,
      fontWeight: FontWeight.w800, // Very bold for titles
      color: AppColors.textPrimary,
      height: 1.2,
      letterSpacing: -0.5,
    ),
    bodyLarge: GoogleFonts.inter(
      fontSize: 18,
      fontWeight: FontWeight.w400,
      color: AppColors.textSecondary,
      height: 1.5,
    ),
    labelLarge: GoogleFonts.inter(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: AppColors.activeText,
    ),
    titleMedium: GoogleFonts.inter(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: AppColors.textPrimary,
    ),
  );
  // Aliases for the new dashboard/signup screens
  static TextStyle get heading1 => theme.displayLarge!;
  static TextStyle get heading2 => theme.titleMedium!.copyWith(fontSize: 24, fontWeight: FontWeight.bold);
  static TextStyle get heading3 => theme.titleMedium!;
  static TextStyle get bodyText => theme.bodyLarge!;
  static TextStyle get caption => theme.bodyMedium!.copyWith(fontSize: 14);
}
