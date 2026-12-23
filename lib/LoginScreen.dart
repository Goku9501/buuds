import 'package:buuds/Widgets/BadgeWidget.dart';
import 'package:buuds/Widgets/MutedText.dart';
import 'package:buuds/Widgets/TextField.dart';
import 'package:buuds/appTheme/AppButton.dart';
import 'package:buuds/appTheme/AppIcons.dart';
import 'package:buuds/appTheme/Colors.dart';
import 'package:buuds/appTheme/FontStyles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late bool obsecureText = true;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.opaque,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: BadgeWidget(
            text: "Budds",
            fontSize: AppFontSizes.badgeFontSize,
          ),
          backgroundColor: Colors.transparent,
          centerTitle: true,
          actions: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Text(
                "Skip",
                style: GoogleFonts.inter(
                  textStyle: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: AppFontSizes.metaDataFontSize,
                    color: AppTextColors.muted,
                  ),
                ),
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 46),
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.iceBlueTint,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: HugeIcon(
                    icon: HugeIcons.strokeRoundedSafari,
                    color: AppColors.skyBlue,
                    size: 40,
                  ),
                ),
                SizedBox(height: 16),
                MutedText(text: "Welcome back , buddy ❤️"),

                SizedBox(height: 1),
                Text(
                  "Sign To Explore",
                  style: GoogleFonts.inter(
                    textStyle: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: AppFontSizes.headLineTextSize,
                      color: AppTextColors.secondary,
                    ),
                  ),
                ),
                // text rices for Explore and nearby words
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "Expl",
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
                        text: "re",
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
                        text: " Nearby",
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
                // Text fields are start from now
                SizedBox(height: 44),
                CustomTextField(
                  textFieldLabel: "Email-Address",
                  hintText: "Email",
                  prefixIcon: HugeIcon(
                    icon: HugeIcons.strokeRoundedMail01,
                    size: 18,
                    color: AppTextColors.muted,
                  ),
                  onButtonClick: () {},
                ),
                SizedBox(height: 26),
                CustomTextField(
                  isObsecureText: obsecureText,
                  textFieldLabel: "Password",
                  hintText: "Password",
                  onButtonClick: () {
                    setState(() {
                      obsecureText = !obsecureText;
                    });
                  },
                  isPasswordField: true,
                  prefixIcon: HugeIcon(
                    icon: HugeIcons.strokeRoundedLock,
                    size: 18,
                    color: AppTextColors.muted,
                  ),
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [BadgeText(text: "Forgot Password?", fontSize: 14)],
                ),
                SizedBox(height: 14),
                CustomButton(
                  onClick: () {},
                  buttonName: "Login",
                  suffixIcon: AppIcons.rightArrow(strokeWidth: 3),
                ),
                SizedBox(height: 30),
                GestureDetector(
                  onTap: () => context.go("/signup"),
                  child: Center(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: "New To Budds?  ",
                            style: GoogleFonts.inter(
                              textStyle: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: AppTextColors.muted,
                                fontSize: AppFontSizes.badgeFontSize2,
                              ),
                            ),
                          ),
                          TextSpan(
                            text: "Create Account",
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
