
import 'package:flutter/material.dart';
import '../../features/splash_screens/splash_screen.dart';
import '../../features/sura_details/sura_details.dart';
import '../../main_layout/main_layout.dart';

class RoutesManger {
  static const String splash="/splash";
  static const String onBoarding="/onBoarding" ;
  static const String mainLayout="/mainLayout";
  static const String suraDetails="/suraDetails";
  static Map<String,WidgetBuilder>routes={
    splash:(context)=>SplashScreen(),//builder function
    mainLayout:(context)=>MainLayout(),
    suraDetails:(context)=>SuraDetails(),
  };

}
