import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islamy_app/ui/home/tabs/time/time_content.dart';
import 'package:islamy_app/utils/app_assets.dart';

import '../../../../utils/app_colors.dart';
import '../../../../utils/app_styles.dart';


class TimeTap extends StatelessWidget {
  const TimeTap({super.key});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: width*0.04),
      child: Column(
        children: [
          Container(
            width: 390,
            height: 301,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              color: AppColors.primaryColor,
              image: DecorationImage(image: AssetImage(AppAssets.containertime),fit: BoxFit.fill),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('16 Jul,\n 2024',style: AppStyles.bold16white,),
                    Text('Pray Time',style: AppStyles.bold20black,),
                    Text('09 Muh,\n 1446',style: AppStyles.bold16white,),
                  ],
                ),
                SizedBox(height:height*0.04 ,),
                Expanded(
                    child: CarouselSlider.builder(
                      itemCount:10 ,itemBuilder:(context, index, realIndex) => TimeContent() ,options:  CarouselOptions(
                      height: 400,
                      aspectRatio: 16/9,
                      viewportFraction: 0.3,
                      initialPage: 0,
                      enableInfiniteScroll: true,
                      enlargeCenterPage: true,
                      enlargeFactor: 0.2,
                      scrollDirection: Axis.horizontal,
                    ),

                    )),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    SizedBox(width: width* 0.02,),
                    Text('Next Pray - 02:32',style: AppStyles.bold20black,),
                    Image.asset(AppAssets.sound)
                  ],
                )

              ],
            ),
          ),
          SizedBox(height: height*0.02,),
          Container(alignment: Alignment.centerLeft,
              child: Text('Azkar',style: AppStyles.bold20white,)),
          SizedBox(height: height*0.02,),
          Row(
            spacing: width*0.06,
            children: [
              Expanded(child: Container(
                width:185 ,height:259 ,
                decoration:BoxDecoration(
                  color: AppColors.blackColor,
                  border: BoxBorder.all(color: AppColors.primaryColor,width: 2),
                  borderRadius: BorderRadius.circular(20),
                ) ,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(AppAssets.bell),
                    Text('Evening Azkar',style: AppStyles.bold20white,)
                  ],
                ),
              )),
              Expanded(child: Container(
                width:185 ,height:259 ,
                decoration:BoxDecoration(
                  color: AppColors.blackColor,
                  border: BoxBorder.all(color: AppColors.primaryColor,width: 2),
                  borderRadius: BorderRadius.circular(20),
                ) ,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Image.asset(AppAssets.bubble),
                    Text('Evening Azkar',style: AppStyles.bold20white,)
                  ],
                ),
              )),
            ],
          )

        ],
      ),
    );
  }
}