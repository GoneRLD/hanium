import 'package:alumni_developer/colors.dart';
import 'package:alumni_developer/presentation/intro/signup/nickname/signup_nickname_controller.dart';
import 'package:alumni_developer/presentation/intro/signup/profile/singup_profile_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpNicknamePage extends StatelessWidget {
  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NicknameController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up'),
        backgroundColor: mainColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
            padding: const EdgeInsets.all(16),
            child: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    SizedBox(
                      height: 50,
                    ),
                    Text(
                      '닉네임 설정',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(
                              color: Colors.black, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      height: 150.0,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            onChanged: (String nickname) {
                              nickname = nickname.trim();
                              if (nickname.isNotEmpty) {
                                //가장자리 공백 제거했을 때 공백인지 체크
                                controller.setEnabledButton(true);
                              } else {
                                controller.setEnabledButton(false);
                              }
                            },
                            controller: controller.nicknameController,
                            decoration: InputDecoration(
                                hintText: '닉네임 입력',
                                focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(color: mainColor))),
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 80.0,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: ObxValue(
                            (res) => ElevatedButton(
                              onPressed: controller.btnable.value
                                  ? controller.next
                                  : null,
                              child: Text('다음'),
                              style: ElevatedButton.styleFrom(
                                primary: mainColor,
                              ),
                            ),
                            controller.btnable,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            )),
      ),
    );
  }
}
