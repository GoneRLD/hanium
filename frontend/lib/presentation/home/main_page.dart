import 'package:alumni_developer/colors.dart';
import 'package:alumni_developer/log_helper.dart';
import 'package:alumni_developer/presentation/home/board/board_page.dart';
import 'package:alumni_developer/presentation/home/board/board_type.dart';
import 'package:alumni_developer/presentation/home/board/posting/posting_page.dart';
import 'package:alumni_developer/presentation/home/contest/detail/contest_detail_page.dart';
import 'package:alumni_developer/presentation/home/friends/friendsPage.dart';
import 'package:alumni_developer/presentation/home/home_page.dart';
import 'package:alumni_developer/presentation/home/notification/notificationMainPage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../components/bar/bottom_navigation_bar.dart';
import '../components/bar/bottom_navigation_bar_controller.dart';
import 'board/board_controller.dart';

class MainPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // final controller = Get.put(MainController());

    final bottomNavigationController = Get.put(BottomNavigationBarController());

    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          switch (bottomNavigationController.currentIndex.value) {
            case 0:
              return HomePage(
                onNavigateToContest: () {
                  bottomNavigationController.changeBottomIndex(2);
                  try {
                    Future.delayed(
                        Duration.zero,
                        () => Get.find<BoardController>()
                            .changeBoardType(BoardType.contest));
                  } catch (e) {
                    LogHelper.print(e);
                  }
                },
                onNavigateToContestDetail: (contestId) => Get.to(
                  const ContestDetailPage(),
                  arguments: {
                    'contestId': contestId,
                  },
                ),
              );
            case 1:
              return FriendsPage();
            case 2:
              return BoardPage();
            case 3:
              return NotificationMainPage();
            default:
              return HomePage();
          }
        }),
      ),
      floatingActionButton: Obx(
        () {
          BoardController? boardController = null;

          if (Get.isRegistered<BoardController>() == true) {
            boardController = Get.find<BoardController>();
          }

          return Visibility(
            visible: bottomNavigationController.currentIndex.value == 2,
            child: boardController != null &&
                    boardController.boardType.value.id != BoardType.contest.id
                ? FloatingActionButton(
                    onPressed: () {
                      Get.to(
                        () => PostingPage(),
                        arguments: {
                          'boardId': boardController?.boardType.value.id,
                        },
                      );
                    },
                    backgroundColor: mainColor,
                    child: const Icon(Icons.add),
                  )
                : Container(),
          );
        },
      ),
      bottomNavigationBar: CustomBottomNavigantionBar(),
    );
  }
}
