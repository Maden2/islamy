import 'package:flutter/material.dart';
import 'package:islamy_app/utils/app_assets.dart';
import 'package:islamy_app/utils/app_styles.dart';
import 'quran_resources.dart';

class SuraItem extends StatelessWidget {
  final int index ;
  const SuraItem({super.key,required this.index});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;
    return Row(
      children: [
        Stack(
          alignment:Alignment.center,
          children: [
            Image.asset(AppAssets.vector),
            Text("${index+1}",style: AppStyles.bold20white,)
          ],
        ),
        SizedBox(width: width * 0.05 ,),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(QuranResources.englishQuranSurasList[index],style: AppStyles.bold20white,),
            Text(QuranResources.versesNumberList[index],style: AppStyles.bold14white,),
          ],
        ),
        Spacer(),
        Text(QuranResources.arabicQuranSurasList[index],style: AppStyles.bold20white,),
      ],
    );
  }
}
