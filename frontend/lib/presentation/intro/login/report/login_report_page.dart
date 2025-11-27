import 'package:alumni_developer/presentation/components/header.dart';
import 'package:alumni_developer/presentation/intro/login/report/login_report_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginReportPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginReportController());

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Header(
              title: 'Login',
              leading: IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: const Icon(Icons.arrow_back),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28.0),
              child: Column(
                children: [
                  SizedBox(height: Get.height * 0.1),
                  Text(
                    '소속 학교를 찾을 수 없습니다\n이메일 주소를 확인해주세요\n문제가 지속될 시\n관리자에게 문의해 주세요',
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: Get.height * 0.07),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton(
                          onPressed: () {
                            Get.dialog(
                              AlertDialog(
                                title: const Text('문의하기'),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SizedBox(
                                      width: Get.width * 0.55,
                                      child: TextField(
                                        controller:
                                            controller.textEditingController,
                                        decoration: const InputDecoration(
                                          hintText: '문의 내용을 입력해주세요',
                                        ),
                                        maxLength: 200,
                                        maxLines: 4,
                                      ),
                                    ),
                                    SizedBox(height: Get.height * 0.02),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: FilledButton(
                                              onPressed:
                                                  controller.requestPostReport,
                                              child: Text('보내기')),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                          child: const Text('문의하기'),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
