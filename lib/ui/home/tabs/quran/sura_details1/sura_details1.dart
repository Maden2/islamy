import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy_app/ui/home/tabs/quran/quran_resources.dart';
import 'package:islamy_app/ui/home/tabs/quran/sura_details/sura_content.dart';
import 'package:islamy_app/utils/app_assets.dart';
import 'package:islamy_app/utils/app_colors.dart';
import 'package:islamy_app/utils/app_styles.dart';

class SuraDetailsScreen1 extends StatefulWidget {
   SuraDetailsScreen1({super.key});

  @override
  State<SuraDetailsScreen1> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen1> {
  List<String> verses = [];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    int index = ModalRoute.of(context)!.settings.arguments as int;
    if (verses.isEmpty){
      loadSuraFile(index);
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(QuranResources.englishQuranSurasList[index],style: AppStyles.bold20primary),
      ),
      body: Stack(
        children: [
          Container(
              color: AppColors.blackBgColor,
              child: Image.asset(AppAssets.detailsBg,width: double.infinity, fit: BoxFit.fill,)),
          Padding(
            padding: EdgeInsets.symmetric(vertical: height * 0.02),
            child: Column(
              children: [
                Text(QuranResources.arabicQuranSurasList[index],style: AppStyles.bold24primary,),
                Expanded(
                    child: verses.isEmpty ?
                    Center(child: CircularProgressIndicator(
                      color: AppColors.primaryColor,
                    ),)
                        :
                    ListView.separated(
                      padding: EdgeInsets.only(top: height *0.04),
                        itemBuilder: (context,index) {
                          return SuraContent(content: verses[index] , index: index,);
                        },
                        separatorBuilder: (context, index) {
                          return SizedBox(height: height* 0.02,);
                        },
                        itemCount: verses.length
                    ) ),
                SizedBox(height: height*0.13,)
              ],
            ),
          )

        ],
      ),
    );
  }

  Future<void> loadSuraFile (int index) async{
   String fileContet = await rootBundle.loadString("assets/files/quran/${index+1}.txt");
   List<String> suraLines = fileContet.split("\n");
   verses = suraLines ;
   setState(() {

   });
  }
}
