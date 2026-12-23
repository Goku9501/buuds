import 'package:buuds/Widgets/TextField.dart';
import 'package:buuds/appTheme/AppButton.dart';
import 'package:buuds/appTheme/AppIcons.dart';
import 'package:buuds/appTheme/FontStyles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

import 'Widgets/MutedText.dart';
import 'appTheme/Colors.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: BadgeText(
          text: "Create Account",
          fontSize: AppFontSizes.metaDataFontSize,
          textColor: Colors.black,
        ),
        leading: GestureDetector(
          onTap: () => context.go("/login"),
          child: Center(
            child: CircularBoxWithIcon(
              icon: AppIcons.leftArrow(color: Colors.black, strokeWidth: 2),
            ),
          ),
        ),
      ),
      body: GestureDetector(
        onTap: FocusScope.of(context).unfocus,
        behavior: HitTestBehavior.opaque,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 40),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 26),
                MutedText(text: "Make your evening better..", fontSize: 14),
                SizedBox(height: 3),
                Text(
                  "Find Spots",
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
                        text: "Ar",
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
                        text: "und",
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
                        text: " You",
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
                SizedBox(height: 35),
                CustomTextField(
                  textFieldLabel: "Full Name",
                  hintText: "Full Name",
                  prefixIcon: HugeIcon(icon: HugeIcons.strokeRoundedProfile02),
                ),
                SizedBox(height: 18),
                CustomTextField(
                  textFieldLabel: "Username",
                  hintText: "@username",
                  prefixIcon: HugeIcon(icon: HugeIcons.strokeRoundedAiUser),
                ),
                SizedBox(height: 18),
                CustomTextField(
                  textFieldLabel: "Email",
                  hintText: "@email",
                  prefixIcon: HugeIcon(icon: HugeIcons.strokeRoundedMail02),
                ),
                SizedBox(height: 18),
                CustomTextField(
                  textFieldLabel: "Mobile Number",
                  hintText: "@mobile",
                  prefixIcon: HugeIcon(icon: HugeIcons.strokeRoundedCall),
                ),
                SizedBox(height: 18),
                CustomTextField(
                  textFieldLabel: "Password",
                  hintText: "@password",
                  isObsecureText: true,
                  isPasswordField: true,
                  prefixIcon: HugeIcon(
                    icon: HugeIcons.strokeRoundedWebProtection,
                  ),
                ),
                SizedBox(height: 26),
                CustomButton(
                  buttonName: "Create Account",
                  suffixIcon: AppIcons.rightArrow(strokeWidth: 2),
                  onClick: () => context.go("/home"),
                ),
                SizedBox(height: 30),
                GestureDetector(
                  onTap: () => context.go("/login"),
                  child: Center(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: "Already Joined Budds?  ",
                            style: GoogleFonts.inter(
                              textStyle: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: AppTextColors.muted,
                                fontSize: AppFontSizes.badgeFontSize2,
                              ),
                            ),
                          ),
                          TextSpan(
                            text: "Log in into Account",
                            style: GoogleFonts.inter(
                              textStyle: TextStyle(
                                fontWeight: FontWeight.w900,
                                color: AppColors.skyBlue,
                                fontSize: AppFontSizes.badgeFontSize2,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CircularBoxWithIcon extends StatelessWidget {
  final HugeIcon icon;
  const CircularBoxWithIcon({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      width: 45,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: Colors.grey.shade100,
      ),
      child: icon,
    );
  }
}
