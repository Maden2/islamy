import 'package:flutter/material.dart';
import 'package:islamy_app/ui/home/home_screen.dart';
import 'package:islamy_app/ui/home/on_boarding_screen.dart';
import 'package:islamy_app/ui/home/tabs/hadeth/hadeth_detials.dart';
import 'package:islamy_app/ui/home/tabs/quran/sura_details/sura_details.dart';
import 'package:islamy_app/ui/home/tabs/quran/sura_details1/sura_details1.dart';
import 'package:islamy_app/utils/app_routes.dart';
import 'package:islamy_app/utils/app_theme.dart';


void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     debugShowCheckedModeBanner: false,
     initialRoute:AppRoutes.onBoardingScreenRouteName ,
     routes: {
       AppRoutes.onBoardingScreenRouteName : (context) => OnBoardingScreen(),
       AppRoutes.homeRouteName : (context) => HomeScreen(),
       AppRoutes.suraDetailsScreen: (context) => SuraDetailsScreen(),
       AppRoutes.suraDetailsScreen1: (context) => SuraDetailsScreen1(),
       AppRoutes.hadethDetails: (context) => HadethDetails(),
     },
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark ,
    );
  }
}
