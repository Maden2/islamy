import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy_app/utils/app_assets.dart';

import '../../../../utils/app_colors.dart';
import '../../../../utils/app_routes.dart';
import '../../../../utils/app_styles.dart';


class HadethTab extends StatefulWidget {
  const HadethTab({super.key});

  @override
  State<HadethTab> createState() => _HadethTabState();
}

class _HadethTabState extends State<HadethTab> {
  List<String> hadithTitles = [];
  List<String> hadithBodies = [];

  @override
  void initState() {
    super.initState();
    loadHadethFiles();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    if (hadithBodies.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    return CarouselSlider.builder(
      itemCount: hadithTitles.length,
      itemBuilder: (context, index, realIndex) {
        return InkWell(
          onTap: () {
            Navigator.pushNamed(
              context,
              AppRoutes.hadethDetails,
              arguments: index,
            );
          },
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.02,
              vertical: height * 0.02,
            ),
            child: Container(
              width: width * 0.75,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: AssetImage(AppAssets.hadethCard),
                  fit: BoxFit.fill,
                ),
              ),
              child: Column(
                children: [
                  SizedBox(height: height * 0.04),
                  Text(
                    hadithTitles[index],
                    style: AppStyles.bold24black,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: height * 0.02),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        hadithBodies[index],
                        maxLines: 20,
                        overflow: TextOverflow.ellipsis,
                        textDirection: TextDirection.rtl,
                        textAlign: TextAlign.center,
                        style: AppStyles.bold16black,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      options: CarouselOptions(
        height: height * 0.65,
        viewportFraction: 0.8,
        enlargeCenterPage: true,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 3),
      ),
    );
  }

  Future<void> loadHadethFiles() async {
    List<String> titles = [];
    List<String> bodies = [];

    for (int i = 1; i <= 50; i++) {
      String content =
      await rootBundle.loadString('assets/files/Hadeeth/h$i.txt');

      List<String> lines = content.split('\n');
      titles.add(lines.first.trim());
      bodies.add(lines.skip(1).join('\n').trim());
    }

    setState(() {
      hadithTitles = titles;
      hadithBodies = bodies;
    });
  }
}


