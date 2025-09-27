import 'package:flutter/material.dart';
import 'package:islami/core/resources/routes_manger/routes_manger.dart';
import 'package:islami/main_layout/quran/sura_item.dart';
import 'package:islami/models/sura_model.dart';
import '../../core/resources/assets/assets_manger.dart';
import '../../core/resources/theme/app-colors.dart';
import 'most_recent_suras.dart';

class MostRecentItem extends StatelessWidget {
  MostRecentItem({super.key, required this.sura, required this.mostRecentKey});
  SuraModel sura;
  GlobalKey<MostRecentSurasState> mostRecentKey;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, RoutesManager.suraDetails,
            arguments:
                SuraDetailArguemnts(sura: sura, mostRecentKey: mostRecentKey));
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.gold,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  sura.suraNameEn,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
                Text(
                  sura.suraNameAr,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
                Text(
                  "${sura.versesNumbers}Verses",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
              ],
            ),
            Image.asset(
              AppImages.mostRecentCardImage,
              color: AppColors.black,
            ),
          ],
        ),
      ),
    );
  }
}
