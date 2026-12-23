import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import '../appTheme/FontStyles.dart';

class MutedText extends StatelessWidget {
  final String text;
  final Color? color;
  final FontWeight? fontWeight;
  final double? fontSize;
  const MutedText({
    super.key,
    required this.text,
    this.color = AppTextColors.muted,
    this.fontWeight = FontWeight.w700,
    this.fontSize = AppFontSizes.metaDataFontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.inter(
        color: color,
        fontWeight: fontWeight,
        fontSize: fontSize,
      ),
    );
  }
}
