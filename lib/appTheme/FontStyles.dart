import 'dart:ui';

import 'package:buuds/appTheme/Colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class AppFontSizes {
  static const double badgeFontSize = 13;
  static const double badgeFontSize2 = 14;
  static const double metaDataFontSize = 16;
  static const double headLineTextSize = 30;
}

class AppTextColors {
  AppTextColors._();

  // Core Text Hierarchy
  static const Color primary = Color(
    0xFF1A1D3B,
  ); // Headings, titles, prices, metrics
  static const Color secondary = Color(
    0xFF475569,
  ); // Editorial light line ("Where Do"), subheadings
  static const Color body = Color(
    0xFF64748B,
  ); // Descriptions, reviews, inactive tabs
  static const Color muted = Color(
    0xFF94A3B8,
  ); // Captions, timestamps, placeholders, axis labels

  // On-Image & On-Primary Text
  static const Color onDark = Color(
    0xFFFFFFFF,
  ); // Hero titles, CTA buttons, price pills
  static const Color onDarkMuted = Color(
    0xD9FFFFFF,
  ); // 85% white — photo location & subtitles

  // Semantic & Status Text
  static const Color link = Color(
    0xFF3B9EFF,
  ); // Active tabs, distance radius, "See all"
  static const Color accentAmber = Color(
    0xFFF59E0B,
  ); // Star ratings, active chart label, Cafe badge
  static const Color headlineDot = Color(
    0xFFF7B94B,
  ); // Signature amber "o" in display headlines
  static const Color success = Color(
    0xFF4EC454,
  ); // "Open Now", "Checked In ✓", "Spots left"
  static const Color danger = Color(
    0xFFF43F5E,
  ); // Form validation errors, Events badge
  static const Color funPurple = Color(0xFF8B5CF6); // Fun Zones category badge
}

class BadgeText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? textColor;
  final FontWeight? fontWeight;
  const BadgeText({
    super.key,
    required this.text,
    this.fontSize = AppFontSizes.badgeFontSize,
    this.textColor = AppColors.skyBlue,
    this.fontWeight = FontWeight.w700,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.inter(
        textStyle: TextStyle(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: textColor,
        ),
      ),
    );
  }
}
