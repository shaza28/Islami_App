import 'package:flutter/material.dart';

import '../../core/resources/assets/assets_manger.dart';
import '../../core/resources/theme/app-colors.dart';

class ThirdScreen extends StatelessWidget {
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.black,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(AppImages.thirdScreen, width: 250),
          const SizedBox(height: 30),
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              "Listen To Holy Quran",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.gold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
