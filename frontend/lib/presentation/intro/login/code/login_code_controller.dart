import 'package:alumni_developer/data/model/login/login_request.dart';
import 'package:alumni_developer/data/repository/auth_repository.dart';
import 'package:alumni_developer/data/repository/jwt_repository.dart';
import 'package:alumni_developer/log_helper.dart';
import 'package:alumni_developer/presentation/home/home_page.dart';
import 'package:alumni_developer/presentation/home/main_page.dart';
import 'package:alumni_developer/presentation/intro/login/code/code_result.dart';
import 'package:alumni_developer/presentation/intro/signup/signup_page.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../components/shake/shake_mode.dart';

class LoginCodeController extends GetxController {
  final isInvalidCode = false.obs;
  var email = '';

  // final isExpired = false.obs;

  final codeController = TextEditingController();

  final code = ''.obs;
  final focusNode = FocusNode();

  final isLoading = false.obs;
  final shakeMode = ShakeMode.None.obs;

  @override
  void onInit() {
    _init();
    super.onInit();
  }

  void _init() async {
    if (Get.arguments != null) {
      email = Get.arguments['email'];
    } else {
      Get.dialog(
        AlertDialog(
          title: const Text('오류'),
          content: const Text('이전 화면으로 이동합니다.'),
          actions: [
            TextButton(
              onPressed: () {
                Get.back();
                Get.back();
              },
              child: const Text('확인'),
            ),
          ],
        ),
      );
      return;
    }

    codeController.addListener(() async {
      code.value = codeController.text;
    });

    code.stream.distinct().listen((code) async {
      if (code.length >= 4) {
        isLoading.value = true;
        focusNode.unfocus();

        try {
          switch (await _requestPostCode()) {
            case CodeResult.login:
              isLoading.value = false;
              isInvalidCode.value = false;
              Get.offAll(() => MainPage());
              break;
            case CodeResult.signup:
              isLoading.value = false;
              isInvalidCode.value = false;
              Get.offAll(() => SignUpPage(),
                  arguments: {'email': Get.arguments['email']});
              break;
            case CodeResult.invalid:
              isInvalidCode.value = true;
              isLoading.value = false;

              showKeyboardByRequestFocus();
              shakeMode.value = ShakeMode.Once;
              Future.delayed(
                const Duration(milliseconds: 500),
                () {
                  shakeMode.value = ShakeMode.None;
                },
              );
            case CodeResult.expired:
              Get.dialog(
                AlertDialog(
                  title: const Text('인증번호 만료'),
                  content: const Text('인증번호가 만료되었습니다. 다시 인증해주세요.'),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Get.back();
                        Get.back();
                        Get.back();
                      },
                      child: const Text('확인'),
                    ),
                  ],
                ),
                barrierDismissible: false,
              );
              break;
            case CodeResult.unknown:
              throw Exception();
          }
        } catch (e) {
          Get.dialog(
            AlertDialog(
              title: const Text('인터넷 연결 오류'),
              content: const Text('인터넷 연결을 확인해주세요.'),
              actions: [
                TextButton(
                  onPressed: () {
                    Get.back();
                    isLoading.value = false;
                  },
                  child: const Text('확인'),
                ),
              ],
            ),
            barrierDismissible: false,
          );
        }

        codeController.text = '';
      } else {
        if (code.isNotEmpty) {
          // isExpired.value = false;
          isInvalidCode.value = false;
        }
      }
    });

    isLoading.listen(
      (isLoading) {
        if (isLoading) {
          Get.dialog(
            const Center(
              child: CircularProgressIndicator(),
            ),
            barrierDismissible: false,
          );
        } else {
          Get.back();
        }
      },
    );
  }

  String getCode(int index) {
    if (code.value.length > index) {
      return code.value[index];
    } else {
      return '';
    }
  }

  void showKeyboardByRequestFocus() async {
    focusNode.unfocus();
    await Future.delayed(const Duration(milliseconds: 100));
    focusNode.requestFocus();
  }

  Future<CodeResult> _requestPostCode() async {
    final response = await AuthRepository().postLogin(
      LoginRequest(email: email, certification: code.value, fcmToken: await FirebaseMessaging.instance.getToken()),
    );
    switch (response.message) {
      case "로그인 성공":
        return CodeResult.login;
      case "이메일 인증 완료":
        return CodeResult.signup;
      case "인증번호가 올바르지 않습니다":
        return CodeResult.invalid;
      case "만료":
        return CodeResult.expired;
      case "Bad Request":
      case "Internal Server Error":
      default:
        return CodeResult.unknown;
    }
  }
}
