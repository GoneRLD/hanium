import 'package:alumni_developer/presentation/home/setting/profile/introduction/edit_profile_introduction_page.dart';
import 'package:alumni_developer/presentation/home/setting/profile/link/edit_profile_link_page.dart';
import 'package:alumni_developer/presentation/home/setting/profile/name/edit_profile_name_page.dart';
import 'package:alumni_developer/presentation/home/setting/setting_components.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return buildBasicSettingScreen(
      title: '프로필 편집',
      onBack: () => Get.back(),
      backgroundColor: const Color(0xFFF8F8F8),
      children: [
        buildSettingMenu(
          text: '닉네임 설정',
          onTap: () {
            Get.to(
              () => const EditProfileNamePage(),
              transition: Transition.cupertino,
            );
          },
        ),
        buildSettingMenu(
          text: '한줄 소개 편집',
          onTap: () {
            Get.to(
              const EditProfileIntroductionPage(),
              transition: Transition.cupertino,
            );
          },
        ),
        buildSettingMenu(text: '프로필 사진 설정', onTap: () => null),
        buildSettingMenu(text: '관심분야 설정', onTap: () => null),
        buildSettingMenu(isShowArrow: true, text: '스킬 설정', onTap: () => null),
        buildSettingMenu(
          text: '링크 추가',
          onTap: () {
            Get.to(const EditProfileLinkPage(),
                transition: Transition.cupertino);
          },
        ),
      ],
    );
  }
}
