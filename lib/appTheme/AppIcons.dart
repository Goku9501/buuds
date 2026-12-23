import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

import 'Colors.dart';

class AppIcons {
  AppIcons._();

  static HugeIcon maps({
    double? size = 13,
    Color color = AppColors.skyBlue,
    double? strokeWidth = 2,
  }) => HugeIcon(
    icon: HugeIcons.strokeRoundedNavigation,
    size: size,
    color: color,
    strokeWidth: strokeWidth,
  );

  static HugeIcon mail({
    double? size,
    Color color = Colors.white,
    double? strokeWidth,
  }) => HugeIcon(
    icon: HugeIcons.strokeRoundedMail01,
    size: size,
    color: color,
    strokeWidth: strokeWidth,
  );

  static HugeIcon person({
    double? size,
    Color color = Colors.white,
    double? strokeWidth,
  }) => HugeIcon(
    icon: HugeIcons.strokeRoundedProfile,
    size: size,
    color: color,
    strokeWidth: strokeWidth,
  );

  static HugeIcon lock({
    double? size,
    Color color = Colors.white,
    double? strokeWidth,
  }) => HugeIcon(
    icon: HugeIcons.strokeRoundedLock,
    size: size,
    color: color,
    strokeWidth: strokeWidth,
  );

  static HugeIcon rightArrow({
    double? size,
    Color color = Colors.white,
    double? strokeWidth,
  }) => HugeIcon(
    icon: HugeIcons.strokeRoundedArrowRight01,
    size: size,
    color: color,
    strokeWidth: strokeWidth,
  );

  static HugeIcon leftArrow({
    double? size,
    Color color = Colors.white,
    double? strokeWidth,
  }) => HugeIcon(
    icon: HugeIcons.strokeRoundedArrowLeft01,
    size: size,
    color: color,
    strokeWidth: strokeWidth,
  );
}
