import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_styles.dart';

class RadioItem extends StatelessWidget {
  const RadioItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadiusGeometry.circular(20),
        image: DecorationImage(image: AssetImage("assets/images/radio_bg.png")),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Radio Ibrahim Al-Akdar" ,style:AppStyles.radioStyle),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ImageIcon(AssetImage('assets/images/stop.png') ,size:40,),
              SizedBox(width: 20,),
              ImageIcon(AssetImage('assets/images/volume_high.png') ,size:40,)
            ],
          )
        ],
      ),
    );
  }
}
