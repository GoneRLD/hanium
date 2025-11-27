import 'package:alumni_developer/colors.dart';
import 'package:alumni_developer/presentation/components/bar/bottom_navigation_bar_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomBottomNavigantionBar
    extends GetView<BottomNavigationBarController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() => BottomNavigationBar(
          backgroundColor: Colors.white,
          currentIndex: controller.currentIndex.value,
          onTap: controller.changeBottomIndex,
          selectedItemColor: mainColor,
          selectedLabelStyle: const TextStyle(color: mainColor),
          // unselectedItemColor: mainColor,
          // unselectedLabelStyle: const TextStyle(color: Colors.black12),
          type: BottomNavigationBarType.fixed,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(icon: Icon(Icons.home), label: '홈'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: '친구찾기'),
            BottomNavigationBarItem(
                icon: Icon(Icons.view_headline), label: '게시판'),
            BottomNavigationBarItem(icon: Icon(Icons.alarm), label: '알림'),
          ],
        ));
  }
}
