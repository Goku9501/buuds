import 'package:buuds/Widgets/BoxIcon.dart';
import 'package:buuds/Widgets/TextField.dart';
import 'package:buuds/appTheme/Colors.dart';
import 'package:buuds/appTheme/FontStyles.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: HitTestBehavior.opaque,
        child: SafeArea(
          child: Transform.translate(
            offset: Offset(0, 30),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              HugeIcon(
                                icon: HugeIcons.strokeRoundedGoogleMaps,
                                size: 16,
                                color: AppColors.skyBlue,
                              ),
                              SizedBox(width: 6),
                              BadgeText(
                                text: "Delhi, India",
                                textColor: AppTextColors.muted,
                              ),
                            ],
                          ),
                          SizedBox(height: 08),
                          Text(
                            "Where Do",
                            style: GoogleFonts.inter(
                              textStyle: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: AppFontSizes.headLineTextSize,
                                color: AppTextColors.secondary,
                              ),
                            ),
                          ),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: "Y",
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
                                  text: "o",
                                  style: GoogleFonts.inter(
                                    textStyle: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      color: AppTextColors.headlineDot,
                                      fontSize: AppFontSizes.headLineTextSize,
                                    ),
                                  ),
                                ),
                                TextSpan(
                                  text: "u",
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
                                  text: " Want to Go?",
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
                          ),
                        ],
                      ),
                      CircularBoxWithIcon(
                        icon: HugeIcon(
                          icon: HugeIcons.strokeRoundedBell,
                          size: 6,
                          color: AppColors.skyBlue,
                        ),
                      ),
                    ],
                  ),
                  CustomTextField(
                    hintText: "Search",
                    prefixIcon: HugeIcon(
                      icon: HugeIcons.strokeRoundedGlobalSearch,
                      color: AppTextColors.muted,
                      size: 08,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
