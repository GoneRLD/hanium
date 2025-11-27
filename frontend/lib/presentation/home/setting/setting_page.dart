import 'package:alumni_developer/presentation/home/setting/delete/setting_delete_page.dart';
import 'package:alumni_developer/presentation/home/setting/notification/notification_setting_page.dart';
import 'package:alumni_developer/presentation/home/setting/profile/edit_profile_page.dart';
import 'package:alumni_developer/presentation/home/setting/setting_components.dart';
import 'package:alumni_developer/presentation/home/setting/setting_controller.dart';
import 'package:alumni_developer/presentation/home/setting/terms/terms_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SettingController());

    return buildBasicSettingScreen(
      title: '설정',
      onBack: Get.back,
      backgroundColor: const Color(0xFFF8F8F8),
      children: [
        buildSettingMenu(
          text: '프로필 편집',
          onTap: () => Get.to(
            () => const EditProfilePage(),
            transition: Transition.cupertino,
          ),
        ),
        buildSettingMenu(
          text: '알림 설정',
          onTap: () => Get.to(
            const NotificationSettingPage(),
            transition: Transition.cupertino,
          ),
        ),
        buildSettingMenu(
          text: '서비스 이용약관 및 개인정보 처리방침',
          onTap: () => Get.to(
            const TermsPage(),
            transition: Transition.cupertino,
          ),
        ),
        buildSettingMenu(
          text: '회원 탈퇴',
          onTap: () => Get.to(() => const SettingDeletePage()),
        ),
        buildSettingMenu(text: '문의하기', onTap: controller.showInquiry),
        _buildLogout(controller.showLogoutAlert),
      ],
    );
  }

  Widget _buildLogout(Function() onTap) {
    return Column(
      children: [
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: InkWell(
            onTap: onTap,
            child: Ink(
              color: Colors.white,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: const Text(
                  '로그아웃',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
