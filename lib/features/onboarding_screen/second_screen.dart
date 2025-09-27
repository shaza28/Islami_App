import 'package:flutter/material.dart';

import '../../core/resources/assets/assets_manger.dart';
import '../../core/resources/theme/app-colors.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.black,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(AppImages.secondScreen, width: 250),
          const SizedBox(height: 30),
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              "Read Quran Anytime",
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
