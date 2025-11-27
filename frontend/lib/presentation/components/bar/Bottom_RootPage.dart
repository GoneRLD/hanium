import 'package:alumni_developer/presentation/home/board/board_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:alumni_developer/presentation/components/bar/bottom_navigation_bar.dart';
import 'package:alumni_developer/presentation/components/bar/bottom_navigation_bar_controller.dart';

import '../../home/friends/friendsPage.dart';
import '../../home/home_page.dart';
import '../../home/notification/notificationMainPage.dart';

class BottomRootPage extends StatelessWidget {
  // 탭별 화면
  static List<Widget> bottomNavigationBar = <Widget>[
    HomePage(),
    FriendsPage(),
    BoardPage(), //이 페이지에 탭바 레이아웃 적용
    NotificationMainPage(),
  ];

  @override
  Widget build(BuildContext context) {
    Get.put(BottomNavigationBarController());

    return Scaffold(
      backgroundColor: context.theme.colorScheme.background,
      // 빈 AppBar 따로 정의
      appBar: PreferredSize(
        child: AppBar(),
        preferredSize: Size.fromHeight(0), //앱바 안보이게 하기
      ),
      // BottomNavgationBarController의 변수가 변하면 화면(페이지) 변경
      body: Obx(() => SafeArea(
          child:
              // static 변수를 이용해 컨트롤러 접근
              bottomNavigationBar[
                  BottomNavigationBarController.to.currentIndex.value])),
      //BottomNavgationBar 컴포넌트
      bottomNavigationBar: CustomBottomNavigantionBar(),
    );
  }
}
