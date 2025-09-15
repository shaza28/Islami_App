
import 'package:flutter/material.dart';

import '../../core/assets/assets_manger.dart';
import '../../core/routes_manger/routes_manger.dart';
import '../../core/theme/app-colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    navigate(); // افضل انى اعمل fuction بدل ما احط ال logic in initState
    ; //من غير ما يكون فى arrowback
  }

  void navigate() {
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, RoutesManger.mainLayout);
    });
  }

  @override
  Widget build(BuildContext context) {
    // وبعدين يستنى 2 ثانية وبعدين يتنقل للاسكرينة الجاية
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 32),
          child: Column(
            children: [
              const Spacer(flex: 10), // مسافة فوق
              Image.asset(AppImages.splashLogo),
              const Spacer(flex: 7), // مسافة تحت
              Image.asset(
                AppImages.branding,
                width: 200,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
