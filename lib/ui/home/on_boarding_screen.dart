import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islamy_app/utils/app_assets.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_routes.dart';

class OnBoardingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white12,
      body: Column(
        children: [
          SizedBox(height: 30,),
          Padding(
            padding: const EdgeInsets.all(0.0),
            child: Image.asset(AppAssets.imgHeader),
          ),

          Expanded(

            child: IntroductionScreen(
              globalBackgroundColor: Colors.transparent,
              pages: [
                PageViewModel(
                  title: 'Welcome To Islmi App',
                  body: ' ',
                  image: Image.asset(
                      AppAssets.intro1

                  ),
                  decoration: PageDecoration(
                      titleTextStyle: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,

                      ),pageColor: Colors.transparent,
                      bodyTextStyle: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                      imageFlex: 3

                  ),
                ),
                PageViewModel(
                  title: 'Welcome To Islami',
                  body:"We Are Very Excited To Have You In Our Community",
                  image: Image.asset(
                    AppAssets.intro2
                  ),
                  decoration: getDecration(),
                ),
                PageViewModel(
                  title: 'Reading the Quran',
                  body: 'Read, and your Lord is the Most Generous',
                  image: Image.asset(
                      AppAssets.intro3

                  ),
                  decoration:getDecration(),
                ),
                PageViewModel(
                  title: 'Bearish',
                  body: 'Praise the name of your Lord, the Most High',
                  image: Image.asset(
                      AppAssets.intro4

                  ),
                  decoration: getDecration(),
                ),
                PageViewModel(
                  title: 'Holy Quran Radio',
                  body: 'You can listen to the Holy Quran Radio through the application for free and easily',
                  image: Image.asset(
                      AppAssets.intro5

                  ),
                  decoration: getDecration(),
                ),

              ],
              next: Text('Next',style: TextStyle(
                  color: AppColors.primaryColor,fontSize: 16,fontWeight: FontWeight.bold
              ),),
              done: Text('Finsih', style: TextStyle(color:AppColors.primaryColor,fontSize: 16,fontWeight: FontWeight.bold)),
              onDone: () {
                Navigator.of(context).pushNamed(AppRoutes.homeRouteName);
              },
              showSkipButton: true,
              skip: Text('Back', style: TextStyle(color: AppColors.primaryColor,fontSize: 16,fontWeight: FontWeight.bold)),
              onSkip: () {
              },
              dotsDecorator: DotsDecorator(
                size: Size(10.0, 10.0),
                color: Colors.white.withOpacity(0.5),
                activeSize: Size(22.0, 10.0),
                activeColor: AppColors.primaryColor,
                activeShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(25.0)),

                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  PageDecoration getDecration(){
    return PageDecoration(
        titleTextStyle: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: AppColors.primaryColor,

        ),pageColor: Colors.transparent,
        bodyTextStyle: TextStyle(
          fontSize: 20,
          color: AppColors.primaryColor,
        ),
        imageFlex: 3

    );
  }
}