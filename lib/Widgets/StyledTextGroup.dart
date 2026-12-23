import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import '../appTheme/FontStyles.dart';

class YellowTextGroup extends StatelessWidget {
  final String beforeStyleText;
  final String yelloText;
  final String afterStyleText;
  final String spacingText;
  const YellowTextGroup({
    super.key,
    required this.beforeStyleText,
    required this.afterStyleText,
    required this.yelloText,
    required this.spacingText,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: beforeStyleText,
            style: GoogleFonts.inter(
              textStyle: TextStyle(
                fontWeight: FontWeight.w800,
                color: AppTextColors.primary,
                fontSize: AppFontSizes.headLineTextSize,
              ),
            ),
          ),
          // orange "O" with headline dot style dot color
          TextSpan(
            text: yelloText,
            style: GoogleFonts.inter(
              textStyle: TextStyle(
                fontWeight: FontWeight.w800,
                color: AppTextColors.headlineDot,
                fontSize: AppFontSizes.headLineTextSize,
              ),
            ),
          ),
          TextSpan(
            text: afterStyleText,
            style: GoogleFonts.inter(
              textStyle: TextStyle(
                fontWeight: FontWeight.w800,
                color: AppTextColors.primary,
                fontSize: AppFontSizes.headLineTextSize,
              ),
            ),
          ),
          // nearby text span
          TextSpan(
            text: spacingText,
            style: GoogleFonts.inter(
              textStyle: TextStyle(
                fontWeight: FontWeight.w800,
                color: AppTextColors.primary,
                fontSize: AppFontSizes.headLineTextSize,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
