import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islamy_app/ui/home/tabs/quran/sura_item.dart';
import 'package:islamy_app/utils/app_assets.dart';
import 'package:islamy_app/utils/app_colors.dart';
import 'package:islamy_app/utils/app_routes.dart';
import 'package:islamy_app/utils/app_styles.dart';
import 'quran_resources.dart';

class QuranTab extends StatelessWidget {
  const QuranTab({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width*0.04
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            cursorColor: AppColors.primaryColor,
            decoration: InputDecoration(
              enabledBorder: builtTextFieldBorder(),
              focusedBorder: builtTextFieldBorder(),
              prefixIcon: Image.asset(AppAssets.iconSearch),
              hintText: "Sura Name",
              hintStyle: AppStyles.bold16white
            ),
          ),
          SizedBox(height: height*0.02,),
          Text("Most Recently",style: AppStyles.bold16white,),
          SizedBox(height: height*0.02,),
          SizedBox(
            height: height* 0.18,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
                itemBuilder:(context, index) {
                  return Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: width* 0.04
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(20)
                    ),
                    child: Row(
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(QuranResources.englishQuranSurasList[index],style: AppStyles.bold24black,),
                            Text(QuranResources.arabicQuranSurasList[index],style: AppStyles.bold24black,),
                            Text(QuranResources.versesNumberList[index],style: AppStyles.bold14black),
                          ],
                        ),
                        Image.asset(AppAssets.mostRecently)
                      ],
                    ),
                  );
                },
                separatorBuilder:(context, index) => SizedBox(width: width*0.02,) ,
                itemCount:10
            ),
          ),
          SizedBox(height: height*0.02,),
          Text("Suras List",style: AppStyles.bold16white,),
          SizedBox(height: height*0.02,),
          Expanded(child: ListView.separated(
            padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: (){
                    Navigator.of(context).pushNamed(AppRoutes.suraDetailsScreen,
                    arguments: index
                    );
                  },
                    child: SuraItem(index: index,));
              },
              separatorBuilder: (context, index) {
                return Divider(
                  color: AppColors.whiteColor,
                  endIndent: width * 0.14,
                  indent: width * 0.14,
                );
              } ,
              itemCount: 114
          )
          )
        ],
      ),
    );
  }
  OutlineInputBorder builtTextFieldBorder() {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
            color: AppColors.primaryColor,
            width: 2
        )
    );
  }
}
