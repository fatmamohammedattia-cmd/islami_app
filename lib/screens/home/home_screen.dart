import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/screens/home/tabs/hadeth_tab.dart';
import 'package:islami_app/screens/home/tabs/quran_tab.dart';
import 'package:islami_app/screens/home/tabs/radio_tab.dart';
import 'package:islami_app/screens/home/tabs/sebha_tab.dart';
import 'package:islami_app/screens/home/tabs/time_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const String routeName = 'homescreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedTap = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.primary,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: false,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        currentIndex: selectedTap,
        onTap: (value) {
          selectedTap = value;
          setState(() {});
        },
        items: [
          BottomNavigationBarItem(
            backgroundColor: AppColors.primary,
            icon: _getBottomNavBarItem("ic_quran", 0),
            label: "Quran",
          ),
          BottomNavigationBarItem(
            backgroundColor: AppColors.primary,
            icon: _getBottomNavBarItem("ic_hadeth", 1),
            label: "Hadeth",
          ),
          BottomNavigationBarItem(
            backgroundColor: AppColors.primary,
            icon: _getBottomNavBarItem("ic_sebha", 2),
            label: "Sebha",
          ),
          BottomNavigationBarItem(
            backgroundColor: AppColors.primary,
            icon: _getBottomNavBarItem("ic_radio", 3),
            label: "Radio",
          ),
          BottomNavigationBarItem(
            backgroundColor: AppColors.primary,
            icon: _getBottomNavBarItem("ic_time", 4),
            label: "Time",
          ),
        ],
      ),
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          tabs[selectedTap],
          Image.asset("assets/images/mosque.png")
        ],
      )
    );
  }

  List<Widget> tabs = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
  Widget _getBottomNavBarItem(String image, int index) {
    return selectedTap == index
        ? Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.black12,
              borderRadius: BorderRadius.circular(20),
            ),
            child: ImageIcon(AssetImage("assets/images/$image.png")),
          )
        : ImageIcon(AssetImage("assets/images/$image.png"));
  }
}
