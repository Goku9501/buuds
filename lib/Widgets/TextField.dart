import 'package:buuds/appTheme/Colors.dart';
import 'package:buuds/appTheme/FontStyles.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

class CustomTextField extends StatefulWidget {
  final String? textFieldLabel;
  final String hintText;
  final bool isPasswordField;
  final HugeIcon prefixIcon;
  final bool isObsecureText;
  final VoidCallback? onButtonClick;
  const CustomTextField({
    super.key,
    required this.hintText,
    required this.prefixIcon,
    this.textFieldLabel,
    this.isObsecureText = false,
    this.onButtonClick,
    this.isPasswordField = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(24),
      borderSide: BorderSide(color: Colors.transparent, width: 0),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 02),
          child: Text(
            widget.textFieldLabel ?? "",
            style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 16),
          ),
        ),
        SizedBox(height: 8),
        TextField(
          obscureText: widget.isObsecureText,
          decoration: InputDecoration(
            suffixIcon: widget.isPasswordField
                ? IconButton(
                    onPressed: widget.onButtonClick,
                    icon: widget.isObsecureText
                        ? HugeIcon(icon: HugeIcons.strokeRoundedEyeOff)
                        : HugeIcon(icon: HugeIcons.strokeRoundedEye),
                  )
                : null,

            contentPadding: EdgeInsets.symmetric(vertical: 17, horizontal: 12),
            prefixIcon: SizedBox(
              height: 30,
              width: 20,
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 16,
                  right: 8,
                ), // Increase `left` to move it further forward
                child: widget.prefixIcon,
              ),
            ),
            hint: Text(
              widget.hintText,
              style: GoogleFonts.inter(
                textStyle: TextStyle(
                  color: AppTextColors.muted,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            hintStyle: GoogleFonts.inter(
              textStyle: TextStyle(color: AppTextColors.muted),
            ),
            errorBorder: border, // Optional: keeps border hidden on error
            focusedErrorBorder: border,
            enabledBorder: border,
            disabledBorder: border,
            border: border,
            focusColor: Colors.transparent,
            focusedBorder: border,
            filled: true,
            fillColor: AppColors.softSurface,
          ),
        ),
      ],
    );
  }
}
