import 'package:flutter/material.dart';
import 'package:islami/main_layout/quran/quran_tab.dart';
import 'package:islami/main_layout/radio/radio_tab.dart';
import 'package:islami/main_layout/tasbeh/tasbeh_tab.dart';
import 'package:islami/main_layout/time/time_tab.dart';

import '../core/resources/assets/assets_manger.dart';
import '../core/resources/theme/app-colors.dart';
import 'hadith/hadith_tab.dart';

class MainLayout extends StatefulWidget {
  MainLayout({super.key});
  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  List<Widget> tabs = const [
    QuranTab(),
    HadithTab(),
    TasbehTab(),
    RadioTab(),
    TimeTab(),
  ];

  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[selectedIndex],
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  BottomNavigationBar _buildBottomNavBar() {
    return BottomNavigationBar(
      currentIndex: selectedIndex, // عشان يحدد التاب النشط
      onTap: _onTab,
      items: [
        BottomNavigationBarItem(
            icon: buildIcon(
                icon: IconAssets.quran, isSelected: selectedIndex == 0),
            label: "Quran"),
        BottomNavigationBarItem(
            icon: buildIcon(
                icon: IconAssets.hadith, isSelected: selectedIndex == 1),
            label: "Hadith"),
        BottomNavigationBarItem(
            icon: buildIcon(
                icon: IconAssets.sebha, isSelected: selectedIndex == 2),
            label: "Sebha"),
        BottomNavigationBarItem(
            icon: buildIcon(
                icon: IconAssets.radio, isSelected: selectedIndex == 3),
            label: "Radio"),
        BottomNavigationBarItem(
            icon: buildIcon(
                icon: IconAssets.time, isSelected: selectedIndex == 4),
            label: "Time"),
      ],
    );
  }

  Widget buildIcon({required String icon, required bool isSelected}) {
    return isSelected
        ? Container(
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 20),
            decoration: BoxDecoration(
              color: AppColors.black.withOpacity(0.6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ImageIcon(
              AssetImage(icon),
              color: AppColors.white,
            ),
          )
        : ImageIcon(
            AssetImage(icon),
            color: AppColors.black,
          );
  }

  void _onTab(int newIndex) {
    setState(() {
      selectedIndex = newIndex;
    });
  }}
