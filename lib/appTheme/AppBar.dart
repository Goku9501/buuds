import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  final Widget title;
  final Widget? widget;
  const CustomAppBar({super.key, required this.title, this.widget});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: widget,
      backgroundColor: Colors.transparent,
      centerTitle: true,
      actions: [
        Container(padding: EdgeInsets.symmetric(horizontal: 30), child: widget),
      ],
    );
  }
}
