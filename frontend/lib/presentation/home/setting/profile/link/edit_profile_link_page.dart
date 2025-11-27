import 'package:alumni_developer/presentation/home/setting/profile/link/edit_profile_link_selected_page.dart';
import 'package:alumni_developer/presentation/home/setting/setting_components.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'edit_profile_link_selected_controller.dart';

class EditProfileLinkPage extends StatelessWidget {
  const EditProfileLinkPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return buildBasicSettingScreen(
      title: '링크 추가',
      children: [
        _buildIconTextButton(
          '인스타그램 링크 추가하기',
          const AssetImage('assets/images/icon_instagram.png'),
          () {
            Get.to(
              const EditProfileLinkSelectedPage(),
              arguments: {'snsType': SnsType.instagram},
              transition: Transition.cupertino,
            );
          },
        ),
        _buildIconTextButton(
          '페이스북 링크 추가하기',
          const AssetImage('assets/images/icon_facebook.png'),
          () {
            Get.to(
              const EditProfileLinkSelectedPage(),
              arguments: {'snsType': SnsType.facebook},
              transition: Transition.cupertino,
            );
          },
        ),
        _buildIconTextButton(
          'Github 링크 추가하기',
          const AssetImage('assets/images/icon_github.png'),
          () {
            Get.to(
              const EditProfileLinkSelectedPage(),
              arguments: {'snsType': SnsType.github},
              transition: Transition.cupertino,
            );
          },
        ),
      ],
    );
  }

  Widget _buildIconTextButton(
      String text, AssetImage assetImage, Function() onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(
              children: [
                SizedBox(
                  width: 40,
                  height: 40,
                  child: Image(
                    image: assetImage,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  text,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w500),
                )
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.only(top: 16),
            height: 1,
            color: const Color(0xFFCCCCCC),
          )
        ],
      ),
    );
  }
}
