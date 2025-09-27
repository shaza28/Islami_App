import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


import '../../core/resources/assets/assets_manger.dart';
import '../../core/resources/routes_manger/routes_manger.dart';
import '../../core/resources/theme/app-colors.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    navigate();
  }

  void navigate() async {
    await Future.delayed(const Duration(seconds: 2)); // انتظار 2 ثانية

    final prefs = await SharedPreferences.getInstance();
    final seenOnBoarding = prefs.getBool("onBoardingSeen") ?? false;

    if (seenOnBoarding) {
      Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);
    } else {
      Navigator.pushReplacementNamed(context, RoutesManager.onBoarding);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 32),
          child: Column(
            children: [
              const Spacer(flex: 10),
              Image.asset(AppImages.splashLogo),
              const Spacer(flex: 7),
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
