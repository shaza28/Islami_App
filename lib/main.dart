

import 'package:flutter/material.dart';

import 'config/theme/theme_manager.dart';
import 'core/resources/routes_manger/routes_manger.dart';

void main() {
  runApp(EslamiApp());
}

class EslamiApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     theme:ThemeManager.light ,
      themeMode:ThemeMode.light ,
      //themeMode:ThemeMode.system , على حسب الجهاز
      debugShowCheckedModeBanner: false,
      routes: RoutesManager.routes,
      initialRoute: RoutesManager.splash
    );
  }
}
