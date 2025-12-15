import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../utils/app_assets.dart';
import '../../../../utils/app_colors.dart';
import '../../../../utils/app_styles.dart';
import 'hadeth_style.dart';



class HadethDetails extends StatefulWidget {
  const HadethDetails({super.key});

  @override
  State<HadethDetails> createState() => _HadethDetailsState();
}

class _HadethDetailsState extends State<HadethDetails> {

  String hadethNumber='';
  String hadeth='';

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    int index=ModalRoute.of(context)?.settings.arguments as int;
    if(hadeth.isEmpty)
      loadSuraFile(index);
    return Scaffold(
      appBar: AppBar(
        title: Text('Hadith ${index+1}',style: AppStyles.bold20primary,),
      ),
      body: Container(
        color: AppColors.blackBgColor,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [

            Image.asset(AppAssets.detailsBg,width: double.infinity,fit: BoxFit.fill,),

            Padding(

              padding: EdgeInsets.symmetric(vertical:height*0.02),
              child: Column(
                children: [
                  Text(hadethNumber,style: AppStyles.bold24primary,),
                  SizedBox(height: height*0.04,),

                  hadeth.isEmpty?Center(child: CircularProgressIndicator(
                    color: AppColors.primaryColor,
                  )):Expanded(
                      child:SingleChildScrollView(child: HadethStyle(content: hadeth ,)) ),
                  SizedBox(height: height*0.15,)
                ],

              ),

            ),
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