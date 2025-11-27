import 'dart:io';

import 'package:alumni_developer/colors.dart';
import 'package:alumni_developer/data/model/member/profile_image/profile_image_request.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../field/signup_field_page.dart';
import 'signup_profile_controller.dart';

class SignUpProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignUpProfileController());

    final imageSize = MediaQuery.of(context).size.width / 4;

    ProfileImageRequest? request;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up'),
        backgroundColor: mainColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: <Widget>[
              SizedBox(
                height: 50,
              ),
              Container(
                child: Obx(
                  () => Center(
                      child: controller.selectedImagePath.isEmpty
                          ? Icon(
                              Icons.account_circle,
                              size: imageSize,
                            )
                          : CircleAvatar(
                              radius: 50,
                              backgroundImage: FileImage(File(
                                  controller.selectedImagePath.toString())))),
                ),
              ),
              SizedBox(
                height: 50,
              ),
              FilledButton(
                  onPressed: () async {
                    request = await controller.getImage();
                    if (request != null) {
                      controller.setEnabledButton(true);
                    }
                  },
                  child: Text('프로필 사진 설정'),
                  style: FilledButton.styleFrom(
                    backgroundColor: mainColor,
                  )),
              SizedBox(
                height: 80,
              ),
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: controller.btnable
                          ? () {
                              //이미지 선택이 일어났을 때만 활성화됨
                              controller
                                  .postProfileImage(request!); //이렇게 쓰는게 위험한가
                              Get.to(() => SignUpFieldPage());
                            }
                          : null,
                      child: Text('다음'),
                      style: FilledButton.styleFrom(backgroundColor: mainColor),
                    ),
                  ),
                ],
              ),
              TextButton(
                  onPressed: () {
                    Get.to(() => SignUpFieldPage()); //이미지 선택이 일어났더라도 무시함
                  },
                  style: TextButton.styleFrom(foregroundColor: Colors.grey),
                  child: Text('Skip for now')),
            ],
          ),
        ),
      ),
    );
  }
}
