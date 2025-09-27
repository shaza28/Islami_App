import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import '../../core/resources/assets/assets_manger.dart';
import 'hadith_item.dart';

class HadithTab extends StatefulWidget {
  const HadithTab({super.key});

  @override
  State<HadithTab> createState() => _HadithTabState();
}

class _HadithTabState extends State<HadithTab> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.hadithBackground),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(AppImages.eslamiLogo),
         // SizedBox(height:5),
        Expanded(
          child: CarouselSlider(
                options: CarouselOptions(
                  height: double.infinity,
                  //height: 450.0,
                  enlargeCenterPage: true,
                  enlargeFactor: 0.2,
                  viewportFraction: 0.8,
                ),
                items: List.generate(50, (index) => index + 1).map((index) {
                  return HadithItem(index: index);
                }).toList(),
              ),
        ),
                  ],
      ),
    );
  }
}
