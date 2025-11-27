import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'contest_create_team_components.dart';
import 'contest_create_team_controller.dart';

class ContestCreateTeamPage extends StatelessWidget {
  const ContestCreateTeamPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ContestCreateTeamController());
    final components = ContestCreateTeamPageComponents();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            components.buildHeader(
                title: '팀 생성',
                actionText: '완료',
                onBackPressed: Get.back,
                onAction: controller.createTeam),
            const SizedBox(height: 40),
            Column(
              children: [
                components.buildTextField('제목',
                    maxLength: 30, onValueChanged: controller.changeTitle),
                components.buildTextField('활동 지역',
                    maxLength: 16, onValueChanged: controller.changeArea),
                components.buildDropdownCount('팀원 수',
                    onValueChanged: controller.changeCount),
                components.buildTextArea('내용 입력',
                    onValueChanged: controller.changeContent),
              ],
            )
          ],
        ),
      ),
    );
  }
}
