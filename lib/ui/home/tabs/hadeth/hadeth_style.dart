import 'package:flutter/material.dart';

import '../../../../utils/app_styles.dart';


class HadethStyle extends StatelessWidget {
  String content;

  HadethStyle({super.key,required this.content,});
  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width*0.02,),
      child: Text( content,style:AppStyles.bold20primary,
        textAlign: TextAlign.center,
        textDirection: TextDirection.rtl,
      ),
    );
  }
}