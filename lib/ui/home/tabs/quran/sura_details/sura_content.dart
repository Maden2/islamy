import 'package:flutter/material.dart';
import 'package:islamy_app/utils/app_assets.dart';
import 'package:islamy_app/utils/app_colors.dart';
import 'package:islamy_app/utils/app_styles.dart';

class SuraContent extends StatefulWidget {
 final String content ;
 final int index ;
  const SuraContent({super.key,required this.content, required this.index});

  @override
  State<SuraContent> createState() => _SuraContentState();
}

class _SuraContentState extends State<SuraContent> {
  Color _containerColor = Colors.transparent;
  Color _textColor = AppColors.primaryColor;
  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () {
        setState(() {
          if (_containerColor == Colors.transparent) {
            _containerColor = AppColors.primaryColor;
            _textColor = AppColors.blackColor;
          } else {
            _containerColor = Colors.transparent;
            _textColor = AppColors.primaryColor;
          }
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: height * 0.02),
        margin: EdgeInsets.symmetric(horizontal: width * 0.04),
        decoration: BoxDecoration(
            color: _containerColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppColors.primaryColor,width: 1)
        ),
        child: Text("${widget.content} [${widget.index+1}]",
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.center,
        style: AppStyles.bold20primary.copyWith(color: _textColor)),
      ),
    );
  }
}
