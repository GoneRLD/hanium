import 'package:alumni_developer/colors.dart';
import 'package:alumni_developer/presentation/components/shake/shake_widget.dart';
import 'package:alumni_developer/presentation/intro/login/code/login_code_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class LoginCodePage extends StatelessWidget {

  //Map signupreq = Get.arguments;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginCodeController());

    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
        backgroundColor: mainColor,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              SizedBox(height: Get.height * 0.1),
              Center(
                child: Text(
                  '학교 이메일로 전송된\n인증번호 4자리를\n입력해 주세요',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: Get.height * 0.05),
              SizedBox(
                width: 0,
                height: 0,
                child: TextField(
                  controller: controller.codeController,
                  focusNode: controller.focusNode,
                  keyboardType: TextInputType.number,
                  autofocus: true,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(4),
                    FilteringTextInputFormatter.digitsOnly
                  ],
                ),
              ),
              Obx(
                () => ShakeWidget(
                  shakeWidth: 10,
                  shakeMode: controller.shakeMode.value,
                  duration: 500,
                  child: Obx(
                    () => Row(
                      children: [
                        _buildSingleCodeField(
                          controller.getCode(0),
                          controller.showKeyboardByRequestFocus,
                        ),
                        _buildSingleCodeField(controller.getCode(1),
                            controller.showKeyboardByRequestFocus),
                        _buildSingleCodeField(controller.getCode(2),
                            controller.showKeyboardByRequestFocus),
                        _buildSingleCodeField(controller.getCode(3),
                            controller.showKeyboardByRequestFocus,
                            isLast: true),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: Get.height * 0.015),
              ObxValue((isInvalidCode) {
                if (isInvalidCode.isTrue) {
                  return const Text(
                    '잘못된 번호입니다. 다시 입력해 주세요',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  );
                } else {
                  return const SizedBox();
                }
              }, controller.isInvalidCode),
              // ObxValue((isExpired) {
              //   if (isExpired.isTrue) {
              //     return const Text(
              //       '인증 시간이 만료되었습니다. 다시 인증해 주세요.',
              //       style: TextStyle(
              //         color: Colors.red,
              //         fontWeight: FontWeight.w600,
              //       ),
              //     );
              //   } else {
              //     return const SizedBox();
              //   }
              // }, controller.isExpired),
              SizedBox(height: Get.height * 0.02),
              const Text(
                '학교 이메일을 확인해주세요',
                style: TextStyle(color: Colors.black54),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Flexible _buildSingleCodeField(String code, Function() onClick,
      {bool isLast = false}) {
    return Flexible(
      flex: 1,
      child: AspectRatio(
        aspectRatio: 1,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: GestureDetector(
            onTap: onClick,
            child: Container(
              color: Colors.black26,
              child: Center(
                child: Text(code, style: const TextStyle(fontSize: 48),),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
