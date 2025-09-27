

import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/resources/assets/assets_manger.dart';
import '../../core/resources/theme/app-colors.dart';

class TasbehTab extends StatefulWidget {
  const TasbehTab({super.key});

  @override
  State<TasbehTab> createState() => _TasbehTabState();
}

class _TasbehTabState extends State<TasbehTab> {
  int counter = 0;
  int tasbehIndex = 0;

  final List<String> tasbeh = [
    "سبحان الله",
    "الحمد لله",
    "الله أكبر",
  ];

  double rotationAngle = 0;

  void increamentCounter() {
    counter++;
    if (counter == 33) {
      counter = 0;
      tasbehIndex++;
      if (tasbehIndex >= tasbeh.length) {
        tasbehIndex = 0;
      }

      rotationAngle += pi ;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.sebhaBackground),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Container(
            alignment: Alignment.center,
            child: Image.asset(AppImages.eslamiLogo),
          ),

          SizedBox(height: 10),

          Center(
            child: Text(
              "سَبِّحِ اسْمَ رَبِّكَ الأعلى ",
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
                fontSize: 28,
              ),
            ),
          ),

           SizedBox(height: 30),

          GestureDetector(
            onTap: increamentCounter,
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Transform.rotate(
                    angle: rotationAngle,
                    child: Image.asset(
                      AppImages.sebhaShape,
                      height: 300,
                      width: 300,
                    ),
                  ),

                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        tasbeh[tasbehIndex],
                        style: TextStyle(
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 24,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "$counter",
                        style: TextStyle(
                          color: AppColors.gold,
                          fontWeight: FontWeight.bold,
                          fontSize: 32,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
