import 'package:buuds/SignupScreen.dart';
import 'package:buuds/appTheme/AppIcons.dart';
import 'package:buuds/appTheme/Colors.dart';
import 'package:buuds/appTheme/FontStyles.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: Container(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              HugeIcon(
                icon: HugeIcons.strokeRoundedGoogleMaps,
                color: AppColors.skyBlue,
                size: 18,
              ),
              SizedBox(width: 3),
              BadgeText(
                text: "Delhi,India",
                textColor: AppTextColors.muted,
                fontWeight: FontWeight.w700,
              ),
            ],
          ),
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 10),
            child: Center(
              child: CircularBoxWithIcon(
                icon: HugeIcon(
                  icon: HugeIcons.strokeRoundedProfile02,
                  color: AppColors.skyBlue,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
