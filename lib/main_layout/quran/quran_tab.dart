

import 'package:flutter/material.dart';
import 'package:islami/main_layout/quran/most_recent_suras.dart';
import 'package:islami/main_layout/quran/sura_item.dart';

import '../../models/sura_model.dart';
import '../../core/resources/assets/assets_manger.dart';
import '../../core/resources/theme/app-colors.dart';
import 'most_recent_item.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<SuraModel> filteredSuras = SuraModel.suras;
 GlobalKey<MostRecentSurasState>mostRecentKey=GlobalKey<MostRecentSurasState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImages.quranTabBackground),
            fit: BoxFit.fill,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                alignment: Alignment.center,
                child: Image.asset(AppImages.eslamiLogo),
              ),
              const SizedBox(height: 5),

              TextField(
                onChanged: (input) {
                  fiterSurasListBySearchKey(input);
                },
                cursorColor: AppColors.white,
                style: TextStyle(
                  fontSize: 18,
                  color: AppColors.ofwhite,
                  fontWeight: FontWeight.w400,
                ),
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: AppColors.gold, width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: AppColors.gold, width: 1),
                  ),
                  prefixIcon: ImageIcon(
                    AssetImage(IconAssets.quran),
                    color: AppColors.gold,
                  ),
                  labelText: "Sura name",
                  labelStyle: TextStyle(
                    color: AppColors.ofwhite,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),


              const SizedBox(height: 10),
              MostRecentSuras(),
              const SizedBox(height: 10),

              Text(
                "Sura List",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.ofwhite,
                ),
              ),
              const SizedBox(height: 10),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                separatorBuilder: (context, index) => Divider(
                  thickness: 2,
                  color: AppColors.white,
                  indent: 20,
                  endIndent: 20,
                ),
                itemBuilder: (context, index) => SuraItem(
                  sura: filteredSuras[index], mostRecentKey:mostRecentKey,
                ),
                itemCount: filteredSuras.length,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void fiterSurasListBySearchKey(String searchKey) {
    filteredSuras = SuraModel.suras
        .where((sura) =>
    sura.suraNameEn.toLowerCase().contains(searchKey.toLowerCase()) ||
        sura.suraNameAr.contains(searchKey))
        .toList();
    setState(() {});
  }
}
