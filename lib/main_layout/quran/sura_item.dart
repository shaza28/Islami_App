
import 'package:flutter/material.dart';
import 'package:islami/core/prefs_manager/prefs_manager.dart';
import 'package:islami/models/most_rescent.dart';
import '../../models/sura_model.dart';
import '../../core/resources/assets/assets_manger.dart';
import '../../core/resources/routes_manger/routes_manger.dart';
import '../../core/resources/theme/app-colors.dart';
import 'most_recent_suras.dart';

class SuraItem extends StatelessWidget {
  const SuraItem({super.key, required this.sura,required this.mostRecentKey});
  final SuraModel sura;
  final GlobalKey<MostRecentSurasState>mostRecentKey;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:(){
        MostRecent.addMostRecent(sura);
         PrefsManager.saveSuraIndex(sura.suraIndex);
        Navigator.pushNamed(context,RoutesManager.suraDetails,arguments:SuraDetailArguemnts(sura: sura, mostRecentKey: mostRecentKey));
      },
       child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(AppImages.suraNumberBackground),
                  Text(
                    sura.suraIndex,
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white),
                  ),
                ],
              ),
              SizedBox(width: 24,),
              Column(
                children: [
                  Text(
                    sura.suraNameEn,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                  Text(
                    sura.versesNumbers,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
              Spacer(),
              Text(
                sura.suraNameAr,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
            ],
          ),
        ),
    );

  }
}
class SuraDetailArguemnts {
  SuraModel sura;
  GlobalKey<MostRecentSurasState>mostRecentKey;

  SuraDetailArguemnts({required this.sura, required this.mostRecentKey});

}
