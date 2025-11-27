import 'package:alumni_developer/presentation/home/setting/setting_components.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'notification_setting_controller.dart';

class NotificationSettingPage extends StatelessWidget {
  const NotificationSettingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NotificationSettingController());

    return buildBasicSettingScreen(
      title: '알림 설정',
      children: [
        const SizedBox(height: 16),
        Obx(
          () => buildToggleBox(
            title: '일반 알림',
            description: '추천 게시물, 공지사항, 이벤트 알림 등',
            value: controller.isGeneralNotification,
            onChanged: controller.changeGeneralNotification,
          ),
        ),
        Obx(
          () => buildToggleBox(
            title: '사용자 알림',
            description: '댓글, 대댓글, 쪽지, 팔로우 알림 등',
            value: controller.isUserNotification,
            onChanged: controller.changeUserNotification,
          ),
        ),
      ],
    );
  }
}
