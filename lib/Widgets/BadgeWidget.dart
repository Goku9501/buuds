import 'package:buuds/appTheme/AppIcons.dart';
import 'package:buuds/appTheme/Colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import '../appTheme/FontStyles.dart';

class BadgeWidget extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? textColor;
  final Color? badgeColor;
  const BadgeWidget({
    super.key,
    required this.text,
    this.fontSize = AppFontSizes.badgeFontSize,
    this.badgeColor = AppColors.iceBlueTint,
    this.textColor = AppColors.skyBlue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12),
      width: 100,
      decoration: BoxDecoration(
        color: badgeColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(child: AppIcons.maps()),
          SizedBox(width: 10),
          BadgeText(text: "Budds"),
        ],
      ),
    );
  }
}
