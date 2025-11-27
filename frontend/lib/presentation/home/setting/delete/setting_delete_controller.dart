import 'package:alumni_developer/data/repository/jwt_repository.dart';
import 'package:alumni_developer/data/repository/member_repository.dart';
import 'package:alumni_developer/presentation/intro/login/email/login_email_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingDeleteController extends GetxController {
  final emailTextEditingController = TextEditingController();
  final codeTextEditingController = TextEditingController();

  final _state = SettingDeleteState.inputEmail.obs;

  SettingDeleteState get state => _state.value;

  void _changeState(SettingDeleteState state) => _state.value = state;

  void requestSendCode() {
    _changeState(SettingDeleteState.inputCode);
  }

  void requestValidateCode() {
    showDeleteCompleteAlert();
  }

  void showInvalidEmailAlert() => _showConfirmAlert(
        title: '이메일 주소를 확인해 주세요',
        onConfirm: Get.back,
      );

  void showInvalidCodeAlert() => _showConfirmAlert(
        title: '인증번호를 확인해 주세요',
        onConfirm: Get.back,
      );

  void showDeleteCompleteAlert() => _showConfirmAlert(
        title: '회원 탈퇴를 완료했습니다.',
        barrierDismissible: false,
        onConfirm: () async {
          await JWTRepository().clearTokens();
          await MemberRepository().clearProfile();

          Get.offAll(LoginEmailPage());
        },
      );

  void _showConfirmAlert({
    required String title,
    bool barrierDismissible = true,
    required Function() onConfirm,
  }) =>
      Get.dialog(
        AlertDialog(
          title: Text(title),
          actions: [
            TextButton(
              onPressed: onConfirm,
              child: const Text('확인'),
            ),
          ],
        ),
        barrierDismissible: barrierDismissible,
      );
}

enum SettingDeleteState {
  inputEmail,
  inputCode,
}
