import 'package:buuds/Screens/HomeScreen.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

import 'appTheme/Colors.dart';
import 'appTheme/FontStyles.dart';

class CustomNavigationBar extends StatefulWidget {
  const CustomNavigationBar({super.key});

  @override
  State<CustomNavigationBar> createState() => _CustomNavigationBarState();
}

class _CustomNavigationBarState extends State<CustomNavigationBar> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    HomeScreen(),
    Center(child: Text("Distance Filter")),
    Center(child: Text("Maps")),
    Center(child: Text("Profile")),
  ];

  Widget _buildNavIcon(dynamic icon, bool isSelected) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 14),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.skyBlue : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: HugeIcon(
        icon: icon,
        color: isSelected ? Colors.white : AppTextColors.muted,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: IndexedStack(index: currentIndex, children: pages),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Theme(
              data: Theme.of(context).copyWith(
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
              ),
              child: BottomNavigationBar(
                backgroundColor: AppColors.iceBlueTint,
                elevation: 0,
                type: BottomNavigationBarType.fixed,
                showSelectedLabels: false,
                showUnselectedLabels: false,
                currentIndex: currentIndex,
                onTap: (index) => setState(() => currentIndex = index),
                items: [
                  BottomNavigationBarItem(
                    icon: _buildNavIcon(
                      HugeIcons.strokeRoundedHome01,
                      currentIndex == 0,
                    ),
                    label: "",
                  ),
                  BottomNavigationBarItem(
                    icon: _buildNavIcon(
                      HugeIcons.strokeRoundedMap,
                      currentIndex == 1,
                    ),
                    label: "",
                  ),
                  BottomNavigationBarItem(
                    icon: _buildNavIcon(
                      HugeIcons.strokeRoundedGoogleMaps,
                      currentIndex == 2,
                    ),
                    label: "",
                  ),
                  BottomNavigationBarItem(
                    icon: _buildNavIcon(
                      HugeIcons.strokeRoundedStudentCard,
                      currentIndex == 3,
                    ),
                    label: "",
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
