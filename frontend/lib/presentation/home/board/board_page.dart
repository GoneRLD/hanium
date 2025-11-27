import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'board_controller.dart';
import 'board_screen.dart';

class BoardPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BoardController());

    return buildBoardScreen(controller);
  }
}
