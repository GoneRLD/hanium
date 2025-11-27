import 'package:alumni_developer/presentation/home/setting/delete/setting_delete_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../setting_components.dart';

class SettingDeletePage extends StatelessWidget {
  const SettingDeletePage({Key? key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SettingDeleteController());

    return buildBasicSettingScreen(
      title: '회원 탈퇴',
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Obx(
                () {
                  switch (controller.state) {
                    case SettingDeleteState.inputEmail:
                      return buildSingleTextField(
                        textEditingController:
                            controller.emailTextEditingController,
                        caption: '학교 이메일 입력',
                        hint: '인증번호를 보낼 학교 이메일 주소를 입력해 주세요',
                      );
                    case SettingDeleteState.inputCode:
                      return buildSingleTextField(
                        textEditingController:
                            controller.codeTextEditingController,
                        caption: '인증번호 입력',
                        hint: '학교 이메일로 전송된 인증번호를 입력해 주세요',
                      );
                  }
                },
              ),
              const SizedBox(height: 24),
              Text(
                '''탈퇴 및 가입을 반복할 경우, 서비스 악용 방지를 위해 재가입이 제한됩니다. 
최초 탈퇴 시에는 가입 시점을 기준으로 1일간 제한되며,
2회 이상 탈퇴를 반복할 경우 30일간 제한됩니다.

탈퇴 후 개인 정보, 시간표 등의 데이터가 삭제되며, 복구할 수 없습니다.
다시 가입하여도, 게시판 등 이용 제한 기록은 초기화되지 않습니다.
작성한 게시물은 삭제되지 않으며, (알수없음)으로 닉네임이 표시됩니다.
자세한 내용은 개인정보처리방침을 확인해주세요.'''
                    .trim(),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                child: Obx(
                  () {
                    switch (controller.state) {
                      case SettingDeleteState.inputEmail:
                        return FilledButton(
                          onPressed: controller.requestSendCode,
                          child: const Text('인증메일 보내기'),
                        );
                      case SettingDeleteState.inputCode:
                        return FilledButton(
                          onPressed: controller.requestValidateCode,
                          child: const Text('회원 탈퇴하기'),
                        );
                    }
                  },
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
