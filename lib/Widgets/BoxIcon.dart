import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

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
