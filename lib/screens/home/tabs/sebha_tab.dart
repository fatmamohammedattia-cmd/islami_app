import 'package:flutter/material.dart';
import 'package:islami_app/core/app_styles.dart';


class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab>
    with SingleTickerProviderStateMixin {
  // final SebhaModel model;
  List<String> tasbehaList = [
    'سبحان الله',
    ' الحمد لله',
    'لا إله الا الله ',
    'الله اكبر ',
  ];
  int tasbehaIndex = 0;
  int counter = 0;
  int tasbehRound = 0;
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 0.1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void onClick() {
    _controller.forward(from: 0);
    setState(() {
      counter++;
      if (counter == 33) {
        tasbehRound++;
        counter = 0;
        if (tasbehaIndex < tasbehaList.length - 1) {
          tasbehaIndex++;
        } else {
          tasbehaIndex = 0;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/sebha_back.png"),
          fit: BoxFit.fill,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 200),
        child: InkWell(
          onTap: onClick,
          child: Column(
            children: [
              Text(
                "سَبِّحِ اسْمَ رَبِّكَ الأعلى ",
                style: AppStyles.sebhaStyle,
              ),
              Image.asset("assets/images/sebha_head.png"),
              Stack(
                alignment: Alignment.center,
                children: [
                  RotationTransition(
                    turns: _rotationAnimation,
                    child: Image.asset("assets/images/sebha_body.png"),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        tasbehaList[tasbehaIndex],
                        style: AppStyles.sebhaStyle,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text('$counter', style: AppStyles.sebhaStyle),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
