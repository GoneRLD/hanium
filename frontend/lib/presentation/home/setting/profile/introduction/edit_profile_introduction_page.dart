import 'package:alumni_developer/presentation/home/setting/setting_components.dart';
import 'package:alumni_developer/presentation/home/setting/setting_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfileIntroductionPage extends StatelessWidget {
  const EditProfileIntroductionPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SettingController());
    final textEditingController = TextEditingController();

    return buildBasicSettingScreen(
      title: '프로필 편집',
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 28),
          child: Column(
            children: [
              buildMultipleTextField(
                caption: '한줄 소개',
                hint: '한줄 소개를 입력해 주세요',
                maxLength: 50,
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(0, 24, 0, 0),
                child: ElevatedButton(
                  onPressed: () =>
                      controller.tryChangeIntroduction(textEditingController.text),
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
