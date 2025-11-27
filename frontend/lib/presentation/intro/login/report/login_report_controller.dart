import 'package:alumni_developer/data/model/member/inquiry/inquiry_request.dart';
import 'package:alumni_developer/data/repository/member_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginReportController extends GetxController {
  final textEditingController = TextEditingController();

  void requestPostReport() async {
    final response = await MemberRepository()
        .postInquiry(InquiryRequest(content: textEditingController.text));

    switch (response.message) {
      case '문의 완료':
        Get.dialog(
          const AlertDialog(
            title: Text('문의 완료'),
            content: Text('You successfully inquired problem'),
          ),
          barrierDismissible: false,
        );

        Future.delayed(const Duration(seconds: 3), () {
          Get.back();
          Get.back();
          Get.back();
        });
        break;
      case 'Bad Request':
      case 'Internal Server Error':
      default:
        Get.dialog(
          AlertDialog(
            title: const Text('인터넷 연결 오류'),
            content: const Text('인터넷 연결을 확인해주세요.'),
            actions: [
              TextButton(
                onPressed: Get.back,
                child: const Text('확인'),
              ),
            ],
          ),
          barrierDismissible: false,
        );
        break;
    }
  }
}
