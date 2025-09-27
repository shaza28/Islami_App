
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/features/sura_details/verse_item.dart';
import 'package:islami/main_layout/quran/sura_item.dart';


import '../../models/sura_model.dart';
import '../../core/resources/assets/assets_manger.dart';
import '../../core/resources/theme/app-colors.dart';

class SuraDetails extends StatefulWidget {
  const SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  late SuraDetailArguemnts suraArguments;
List<String>verses=[];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    suraArguments = ModalRoute.of(context)?.settings.arguments as SuraDetailArguemnts;
    loadSuraContent(suraArguments.sura.suraIndex); // استدعاء هنا مرة واحدة
  }
  @override
  void dispose(){
    super.dispose();
    suraArguments.mostRecentKey.currentState?.fetchMostRecent();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(suraArguments.sura.suraNameEn),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(AppImages.imgLeftCorner),
                  Text(
                    suraArguments.sura.suraNameAr,
                    style: TextStyle(
                      color: AppColors.gold,
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                  Image.asset(AppImages.imgRightCorner),
                ],
              ),
            ],
          ),
          Expanded(
            child:verses.isEmpty
                ? Center(
              child: CircularProgressIndicator(
                color: AppColors.gold,
              ),
            )
                :ListView.builder(itemBuilder:(context,index)=>VerseItem(verse: verses[index]),itemCount:verses.length ,)
          ),
        ],
      ),
    );
  }

  void loadSuraContent(String suraIndex) async {
    String filePath = "assets/files/suras/$suraIndex.txt";
    String fileContent = await rootBundle.loadString(filePath);
    List<String> suraLines = fileContent.trim().split("\n");
    for (int i = 0; i < suraLines.length; i++) {
      suraLines[i] += "[${i + 1}]";
      await Future.delayed(Duration(seconds: 1),(){});
      setState(() {
        verses=suraLines;
      });
    }

  }
}
/* without card shape=> in this case ,we will delete verse_item
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../resources/assets/assets_manger.dart';
import '../../resources/theme/app-colors.dart';
import '../../models/sura_model.dart';

class SuraDetails extends StatefulWidget {
  const SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  late SuraModel suraArguments;
  String suraContent = "";

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    suraArguments = ModalRoute.of(context)?.settings.arguments as SuraModel;
    loadSuraContent(suraArguments.suraIndex); // استدعاء هنا مرة واحدة
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(suraArguments.suraNameEn),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(AppImages.imgLeftCorner),
                  Text(
                    suraArguments.suraNameAr,
                    style: TextStyle(
                      color: AppColors.gold,
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                  Image.asset(AppImages.imgRightCorner),
                ],
              ),
            ],
          ),
          Expanded(
            child: suraContent.isEmpty
                ? Center(
              child: CircularProgressIndicator(
                color: AppColors.gold,
              ),
            )
                : Text(
              suraContent,
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              style: TextStyle(
                color: AppColors.gold,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void loadSuraContent(String suraIndex) async {
    String filePath = "assets/files/suras/$suraIndex.txt";
    String fileContent = await rootBundle.loadString(filePath);
    List<String> suraLines = fileContent.trim().split("\n");
    for (int i = 0; i < suraLines.length; i++) {
      suraLines[i] += "[${i + 1}]";
    }
    suraContent = suraLines.join();
    //suraContent = fileContent;
    setState(() {});
  }
}
*/
