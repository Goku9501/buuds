import 'package:buuds/appTheme/FontStyles.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

import 'Colors.dart';

class CustomButton extends StatelessWidget {
  final HugeIcon? prefixIcon;
  final HugeIcon? suffixIcon;
  final String buttonName;
  final VoidCallback? onClick;
  const CustomButton({
    super.key,
    this.prefixIcon,
    this.suffixIcon,
    required this.buttonName,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.skyBlue,
              foregroundColor: Colors.white,
              elevation: 0,
              minimumSize: Size(double.infinity, 50),
            ),
            onPressed: onClick,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(width: 5),
                ?prefixIcon,
                BadgeText(
                  text: buttonName,
                  textColor: Colors.white,
                  fontSize: AppFontSizes.metaDataFontSize,
                  fontWeight: FontWeight.w800,
                ),
                SizedBox(width: 5),
                ?suffixIcon,
              ],
            ),
          ),
        ),
      ],
    );
  }
}
