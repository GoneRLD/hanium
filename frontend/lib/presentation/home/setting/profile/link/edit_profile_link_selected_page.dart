import 'package:alumni_developer/presentation/home/setting/setting_components.dart';
import 'package:alumni_developer/presentation/home/setting/setting_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'edit_profile_link_selected_controller.dart';

class EditProfileLinkSelectedPage extends StatelessWidget {
  const EditProfileLinkSelectedPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EditProfileLinkSelectedController());
    final settingController = Get.put(SettingController());

    return buildBasicSettingScreen(
      title: '프로필 편집',
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ObxValue(
                (data) => buildMultipleTextField(
                  caption: '${data.value.name} 링크',
                  hint: '${data.value.name} 링크를 입력해 주세요',
                  textEditingController: controller.textEditingController,
                ),
                controller.snsType,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    settingController.tryChangeLink(
                      controller.snsType.value,
                      controller.textEditingController.text,
                    );
                  },
                  child: const Text('저장'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
