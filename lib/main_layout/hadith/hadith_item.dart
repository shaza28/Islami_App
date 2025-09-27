
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:islami/models/hadith_model.dart';

import '../../core/resources/assets/assets_manger.dart';
import '../../core/resources/theme/app-colors.dart';

class HadithItem extends StatefulWidget {
  final int index;
  HadithItem({super.key, required this.index});

  @override
  State<HadithItem> createState() => _HadithItemState();
}

class _HadithItemState extends State<HadithItem> {
  HadithModel? hadith;

  @override
  void initState() {
    super.initState();
    loadHadithContent(widget.index);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:EdgeInsets.only(
        bottom: 20,
      ) ,
      padding: EdgeInsets.only(
        top: 12,
        right: 8,
        left: 8,
      ),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.hadithCardBackground),
        ),
        color: AppColors.gold,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    AppImages.imgLeftCorner,
                    color: AppColors.black,
                  ),
                  Image.asset(
                    AppImages.imgRightCorner,
                    color: AppColors.black,
                  ),
                ],
              ),
              Text(
                hadith?.title ?? "",
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black),
              ),
            ],
          ),
          Expanded(
            child: hadith == null
                ? Center(
              child: CircularProgressIndicator(
                color: AppColors.black,
              ),
            )
                : SingleChildScrollView(
              child: Text(
                hadith!.content,
                textDirection: TextDirection.rtl,
                textAlign:TextAlign.center ,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black),
              ),
            ),
          ),
          Image.asset(
            AppImages.bottomDecoration,
            color: AppColors.black,
          ),
        ],
      ),
    );
  }

  void loadHadithContent(int index) async {
    String filePath = "assets/hadith/hadith/h$index.txt";
    String hadithContent = await rootBundle.loadString(filePath);
    List<String> hadithLine = hadithContent.trim().split("\n");
    String title = hadithLine[0];
    hadithLine.removeAt(0);
    String content = hadithLine.join();
    await Future.delayed(Duration(seconds: 1));
    hadith = HadithModel(title: title, content: content);
    setState(() {});
  }
}

