
import 'package:flutter/material.dart';

import '../../../features/onboarding_screen/onboarding_screen.dart';
import '../../../features/splash_screens/splash_screen.dart';
import '../../../features/sura_details/sura_details.dart';
import '../../../main_layout/main_layout.dart';
import '../../../main_layout/quran/quran_tab.dart';

class RoutesManager {
  static const String splash = "/splash";
  static const String onBoarding = "/onBoarding";
  static const String mainLayout = "/mainLayout";
  static const String suraDetails = "/suraDetails";
  static const String quranTab = "/quranTab";

  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    onBoarding: (context) => const OnBoarding(),
    mainLayout: (context) => MainLayout(),
    suraDetails: (context) => const SuraDetails(),
    quranTab: (context) => const QuranTab(),


  };
}
