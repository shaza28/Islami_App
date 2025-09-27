import 'package:flutter/material.dart';
import '../../core/resources/assets/assets_manger.dart';

import '../../core/resources/theme/app-colors.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.black,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 70, vertical: 16),
            child: Image.asset(AppImages.eslamiLogo),
          ),
          const SizedBox(height: 40),
          Image.asset(AppImages.firstScreen),
          const Padding(
            padding: EdgeInsets.all(40),
            child: Text(
              "Welcome To Islami App",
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
