
import 'package:flutter/material.dart';

import '../../core/assets/assets_manger.dart';
import '../../core/routes_manger/routes_manger.dart';
import '../../core/theme/app-colors.dart';
import '../../models/sura_model.dart';

class SuraItem extends StatelessWidget {
  final SuraModel sura;

  const SuraItem({super.key, required this.sura});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:(){
        Navigator.pushNamed(context,RoutesManger.suraDetails,arguments: sura);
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