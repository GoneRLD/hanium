import 'package:alumni_developer/data/model/member/email_validate/email_validate_request.dart';
import 'package:alumni_developer/data/repository/member_repository.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart';

import '../login_result.dart';

class LoginEmailController extends GetxController {
  final loginFormKey = GlobalKey<FormState>();
  final emailTextController = TextEditingController();

  final isEmailValid = false.obs;

  final isLoading = false.obs;
  final loginResult = PublishSubject<LoginResult?>();

  @override
  void onReady() {
    super.onReady();
    _init();
  }

  void _init() {
    emailTextController.addListener(() {
      isEmailValid.value = GetUtils.isEmail(emailTextController.text);
    });
  }

  void login() async {
    if (loginFormKey.currentState?.validate() == true) {
      isLoading.value = true;
      loginResult.add(await _postEmailValidate(emailTextController.text));
      isLoading.value = false;
    }
  }

  Future<LoginResult> _postEmailValidate(String email) async {
    try {
      final response = await MemberRepository()
          .postEmailValidate(EmailValidateRequest(email: email));

      switch(response.message) {
        case "인증번호 발급 완료":
          return LoginResult.success;
        case "Bad Request":
        case "학교 이메일 형식이 아닙니다.":
          return LoginResult.unknownSchool;
        case "Internal Server Error":
        default:
            print(response.message);
            return LoginResult.noInternet;
      }
    } catch (e) {
      return LoginResult.noInternet;
    }
  }
}
