import 'package:flutter/material.dart';

import '../../core/resources/theme/app-colors.dart';



class VerseItem extends StatelessWidget {
  String verse;
  VerseItem({super.key, required this.verse});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(8),
      elevation: 30,
      color: AppColors.gold.withOpacity(0.7),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text(
          verse,
          textAlign: TextAlign.center,
          textDirection: TextDirection.rtl,
          style: TextStyle(
            color: AppColors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
