import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy_app/utils/app_assets.dart';

import '../../../../utils/app_colors.dart';
import '../../../../utils/app_styles.dart';



class HadethItem extends StatefulWidget {
  const HadethItem({super.key});

  @override
  State<HadethItem> createState() => _HadethItemState();
}

class _HadethItemState extends State<HadethItem> {
  String hadethNumber='';
  String hadeth='';
  @override
  Widget build(BuildContext context) {
    int index=ModalRoute.of(context)?.settings.arguments as int;
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    if(hadeth.isEmpty)
      loadSuraFile(index);
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal:width*0.02,vertical: height*0.02 ),
      child: Container(
        width: width*0.75,
        decoration: BoxDecoration(
            color: AppColors.primaryColor,
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(image: AssetImage(AppAssets.hadethBg),fit: BoxFit.fill)
        ),
        child: Column(
          children: [
            SizedBox(height: height*0.04,),
            Text(hadethNumber,style: AppStyles.bold24black,),
            SizedBox(height: height*0.04,),
            Text(hadeth,
              style: AppStyles.bold14black,textDirection: TextDirection.rtl,textAlign: TextAlign.center,)


          ],
        ),

      ),
    );
  }

  Future<void>loadSuraFile(int index)async{
    String fileContent=await rootBundle.loadString('assets/files/Hadeeth/h${index+1}.txt');
    List<String>hadtihContent=fileContent.split('\n');
    String title = hadtihContent.isNotEmpty ? hadtihContent.first.trim() : '';
    hadethNumber=title;
    String body = hadtihContent.length > 1 ? hadtihContent.sublist(1).join('\n').trim() : '';
    hadeth=body;
    setState(() {

    });
  }
}