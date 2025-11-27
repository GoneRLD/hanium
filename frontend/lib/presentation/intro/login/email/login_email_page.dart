import 'dart:async';

import 'package:alumni_developer/presentation/intro/login/code/login_code_page.dart';
import 'package:alumni_developer/presentation/intro/login/report/login_report_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../colors.dart';
import '../../../components/header.dart';
import '../../signup/signup_page.dart';
import 'login_email_controller.dart';
import '../login_result.dart';

class LoginEmailPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _LoginEmailPageState();
}

class _LoginEmailPageState extends State<LoginEmailPage> {
  late StreamSubscription<LoginResult?> loginResultStreamSubscription;
  late StreamSubscription<bool> isLoadingStreamSubscription;

  @override
  void reassemble() {
    loginResultStreamSubscription.cancel();
    isLoadingStreamSubscription.cancel();
    super.reassemble();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginEmailController());

    _initListener(controller);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        backgroundColor: mainColor,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Form(
                      key: controller.loginFormKey,
                      child: TextFormField(
                        controller: controller.emailTextController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          hintText: '학교 이메일 주소를 입력하세요',
                          border: UnderlineInputBorder(
                            borderSide: BorderSide(color: mainColor),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: mainColor),
                          ),
                        ),
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                      ),
                    ),
                    const SizedBox(height: 16.0),
                    const Expanded(child: SizedBox()),
                    Row(
                      children: [
                        Expanded(
                          child: ObxValue(
                            (isEmailValid) => FilledButton(
                              onPressed:
                                  isEmailValid.isTrue ? controller.login : null,
                              child: const Text('로그인'),
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: mainColor),
                            ),
                            controller.isEmailValid,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _initListener(LoginEmailController controller) {
    loginResultStreamSubscription = controller.loginResult.listen(
      (result) {
        switch (result) {
          case LoginResult.success:
            Get.to(() => LoginCodePage(), arguments: {
              'email': controller.emailTextController.text
            }); //여기서 넘겨줌
            break;
          case LoginResult.loading:
            break;
          case LoginResult.unknownSchool:
            Get.to(() => LoginReportPage());
            break;
          case LoginResult.noAccount:
            Get.to(() => SignUpPage());
            break;
          case LoginResult.noInternet:
            Get.showSnackbar(
              const GetSnackBar(
                title: '인터넷 연결 오류',
                message: '인터넷 연결을 확인해주세요.',
                duration: Duration(seconds: 2),
              ),
            );
            break;
          default:
            break;
        }
      },
    );

    isLoadingStreamSubscription = controller.isLoading.listen(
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
}
