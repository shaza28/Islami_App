import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/resources/routes_manger/routes_manger.dart';
import '../../core/resources/theme/app-colors.dart';

import 'first_screen.dart';
import 'second_screen.dart';
import 'third_screen.dart';
import 'fourth_screen.dart';
import 'fifth_screen.dart';

class OnBoarding extends StatefulWidget {
  const OnBoarding({super.key});

  @override
  State<OnBoarding> createState() => _OnBoardingState();
}

class _OnBoardingState extends State<OnBoarding> {
  final PageController _controller = PageController();
  int index = 0;

  Future<void> _completeOnBoarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("onBoardingSeen", true);
    Navigator.pushReplacementNamed(context, RoutesManager.quranTab);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (value) => setState(() => index = value),
                children: const [
                  FirstScreen(),
                  SecondScreen(),
                  ThirdScreen(),
                  FourthScreen(),
                  FifthScreen(),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: _completeOnBoarding,
                    child: Text(
                      "Skip",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: AppColors.gold,
                      ),
                    ),
                  ),
                  Row(
                    children: List.generate(
                      5,
                          (i) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: CustomeIndicator(active: index == i),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      if (index == 4) {
                        _completeOnBoarding();
                      } else {
                        _controller.animateToPage(
                          index + 1,
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.linear,
                        );
                      }
                    },
                    child: Text(
                      index == 4 ? "Finish" : "Next",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: AppColors.gold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomeIndicator extends StatelessWidget {
  final bool active;
  const CustomeIndicator({super.key, required this.active});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: active ? 18 : 7,
      height: 7,
      decoration: BoxDecoration(
        color: active ? AppColors.gold : AppColors.gray,
        borderRadius: BorderRadius.circular(100),
      ),
    );
  }
}
