import 'package:alumni_developer/presentation/home/board/board_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../home/friends/friendsPage.dart';
import '../../home/home_page.dart';
import '../../home/notification/notificationMainPage.dart';

class BottomNavigationBarController extends GetxController {
  //페이지에서 get.find()없이 클래스명으로 컨트롤러 사용가능
  static BottomNavigationBarController get to => Get.find();

  final RxInt currentIndex = 0.obs;

  static List<Widget> bottomNavigationBar = <Widget>[
    HomePage(),
    FriendsPage(), //페이지 생성만 해놓기
    BoardPage(), //찾아서 이름을 바꿔, 이게 맞는지는 잘 모르겠음
    NotificationMainPage(), //이건 만들어야함
  ];

  void changeBottomIndex(int index) {
    currentIndex(index);
  }
}
