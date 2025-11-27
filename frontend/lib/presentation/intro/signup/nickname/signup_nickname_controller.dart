import 'package:alumni_developer/data/repository/member_repository.dart';
import 'package:alumni_developer/log_helper.dart';
import 'package:alumni_developer/presentation/home/notification/notification_controller.dart';
import 'package:alumni_developer/presentation/intro/hell_storage.dart';
import 'package:alumni_developer/presentation/intro/hell_storage.dart';
import 'package:alumni_developer/presentation/intro/hell_storage.dart';
import 'package:alumni_developer/presentation/intro/hell_storage.dart';
import 'package:alumni_developer/presentation/intro/hell_storage.dart';
import 'package:alumni_developer/presentation/intro/signup/profile/singup_profile_page.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:alumni_developer/data/model/member/signup/sign_up_request.dart';

class NicknameController extends GetxController {
  TextEditingController nicknameController = TextEditingController();

  final MemberRepository _memberRepository = MemberRepository();
  final btnable = false.obs;
  final controller = Get.put(NotificationController());

  @override
  void onInit() {
    super.onInit();
  }

  /* void _init(){
    if(Get.arguments[0] != null){
      classOf = Get.arguments[0];
    }
    else{
      debugPrint("학번 안넘어옴");
    }
    if(Get.arguments[1] != null){
      major = Get.arguments[1];
    }
    else{
      debugPrint("전공 안넘어옴");
    }
  }
 */

  void next() {
    //nickname 입력했는지 체크하고 req 객체 만들어서 post 요청하기
    if ((nicknameController.text).trim() != '') {
      final signupReq = SignUpRequest(
          email: HellStorage().email, // Get.arguments['email'],
          agreement1: true, // Get.arguments['allAgree'],
          agreement2: true, // Get.arguments['allAgree'],
          classOf: HellStorage().classOf, // Get.arguments['classOf'],
          major: HellStorage().major, // Get.arguments['major'],
          nickname: nicknameController.text,
          fcmToken: controller.fcmToken!); //sprint3 진행 시 여기에 적용해야함

      LogHelper.print("postSignup");
      postSignup(signupReq);
    }
  }

  void setEnabledButton(bool value) {
    btnable.value = value;
  }

  Future<void> postSignup(SignUpRequest request) async {
    LogHelper.print("postSignup");
    try {
      final response = await _memberRepository.postSignUp(request);
      debugPrint(response.message);
      LogHelper.print(response.message);
      switch (response.code) {
        case 200:
          Get.to(() => SignUpProfilePage());
          break;
        case 400:
          Get.showSnackbar(
            const GetSnackBar(
              title: '회원가입 오류',
              message: '검증되지 않은 이메일 입니다.',
              duration: Duration(seconds: 2),
            ),
          );
          break;
        case 404:
          Get.showSnackbar(
            const GetSnackBar(
              message: '이미 존재하는 닉네임 입니다.',
              duration: Duration(seconds: 2),
            ),
          );
          break;
      }
    } catch (e) {
      // 예외처리를 위한 코드
      // code for handling exception
      LogHelper.print("ERROR: $e");
      Get.showSnackbar(
        const GetSnackBar(
          message: '오류가 발생하였습니다!',
          duration: Duration(seconds: 2),
        ),
      );
    }
  }
}
