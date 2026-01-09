import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/models/hadeth_model.dart';

class HadethTab extends StatefulWidget {
   HadethTab({super.key});
  @override
  State<HadethTab> createState() => _HadethTabState();
}

class _HadethTabState extends State<HadethTab> {

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
            image: AssetImage("assets/images/hadeth_back.png"),
            fit: BoxFit.fill
        ),
      ),
      child: CarouselSlider(
        options: CarouselOptions(height: double.infinity),
        items: [1,2,3,4,5].map((model) {
          return Builder(
            builder: (BuildContext context) {
              return Container(
                padding: EdgeInsetsGeometry.only(top: 150),
                  child: Stack(
                    alignment: Alignment.topCenter,
                      children: [
                        Image.asset("assets/images/hadeth_card.png"),
                        Text("data $model")
                      ],
                  )
              );
            },
          );
        }).toList(),
      ),
    );

  }


}
