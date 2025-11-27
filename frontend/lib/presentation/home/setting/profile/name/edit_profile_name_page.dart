import 'package:alumni_developer/presentation/home/setting/setting_components.dart';
import 'package:alumni_developer/presentation/home/setting/setting_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfileNamePage extends StatelessWidget {
  const EditProfileNamePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SettingController());
    final TextEditingController textEditingController = TextEditingController();

    return buildBasicSettingScreen(
      title: '프로필 편집',
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 28),
          child: Column(
            children: [
              buildSingleTextField(
                textEditingController: textEditingController,
                caption: '닉네임 설정',
                hint: '닉네임을 입력해 주세요',
                maxLength: 15,
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(0, 24, 0, 0),
                child: ElevatedButton(
                  onPressed: () =>
                      controller.tryChangeNickname(textEditingController.text),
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
