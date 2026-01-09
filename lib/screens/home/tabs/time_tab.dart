import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_styles.dart';

class TimeTab extends StatefulWidget {
  const TimeTab({super.key});

  @override
  State<TimeTab> createState() => _TimeTabState();
}

class _TimeTabState extends State<TimeTab> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/time_back.png"),
          fit: BoxFit.fill,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 200),
            Container(
              height: 300,
              decoration: BoxDecoration(
                color: AppColors.timeBg,
                borderRadius: BorderRadiusGeometry.circular(40),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(
                      "assets/images/time_bg.png",
                      fit: BoxFit.fill,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text("16 Jul,\n2024", style: AppStyles.timeStyle),
                        Text(
                          "Pray Time \n Tuesday",
                          style: AppStyles.timeStyle2,
                        ),
                        Text("09 Muh,\n1446", style: AppStyles.timeStyle),
                      ],
                    ),
                  ),
                  CarouselSlider(
                    options: CarouselOptions(
                      height: double.infinity,
                      viewportFraction: 0.3,
                      enlargeCenterPage: false,
                      enableInfiniteScroll: false,
                    ),
                    items: [1, 2, 3, 4, 5].map((model) {
                      return Builder(
                        builder: (BuildContext context) {
                          return Container(
                            padding: EdgeInsetsGeometry.only(top: 100),
                            child: Stack(
                              alignment: Alignment.topCenter,
                              children: [
                                Image.asset(
                                  "assets/images/time_carsoul_bg.png",
                                ),
                                Positioned(
                                  height: 128,
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Text("ASR", style: AppStyles.timeStyle),
                                      Text(
                                        "04:38",
                                        style: AppStyles.timeStyle.copyWith(
                                          fontSize: 32,
                                        ),
                                      ),
                                      Text("PM", style: AppStyles.timeStyle),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    }).toList(),
                  ),
                  Positioned(
                    bottom: 20,
                    right: 30,
                    child: Row(
                      children: [
                        Text("Next Pray - 02:32", style: AppStyles.timeStyle2),
                        SizedBox(width: 30),
                        ImageIcon(
                          AssetImage('assets/images/volume_slash.png'),
                          size: 40,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Text("Azkar", style: AppStyles.timeStyle),
            SizedBox(height: 20),
            Row(
              spacing: 20,
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(
                      color: AppColors.black,
                      border: Border.all(
                        color: AppColors.primary,
                        width: 2,
                        style: BorderStyle.solid,
                      ),
                      borderRadius: BorderRadiusGeometry.circular(20),
                    ),
                    child: Column(
                      children: [
                        Image.asset("assets/images/evening_azkar_ic.png"),
                        Text(
                          "Evening Azkar",
                          style: AppStyles.timeStyle.copyWith(fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(
                      color: AppColors.black,
                      border: Border.all(
                        color: AppColors.primary,
                        width: 2,
                        style: BorderStyle.solid,
                      ),
                      borderRadius: BorderRadiusGeometry.circular(20),
                    ),
                    child: Column(
                      children: [
                        Image.asset("assets/images/morning_azkar_ic.png"),
                        Text(
                          "Morning Azkar",
                          style: AppStyles.timeStyle.copyWith(fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
