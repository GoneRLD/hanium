import 'package:alumni_developer/data/model/base_response.dart';
import 'package:alumni_developer/data/model/member/inquiry/inquiry_request.dart';
import 'package:alumni_developer/data/repository/jwt_repository.dart';
import 'package:alumni_developer/presentation/home/setting/profile/link/edit_profile_link_selected_controller.dart';
import 'package:alumni_developer/presentation/intro/login/email/login_email_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/repository/member_repository.dart';
import '../../../data/repository/profile_repository.dart';
import '../../../support/safe_request.dart';

class SettingController extends GetxController {
  final _profile = MemberRepository().getProfile();

  late final memberId = _profile.then((value) => value.memberId);

  void showLogoutAlert() {
    Get.dialog(
      AlertDialog(
        title: const Text('로그아웃'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(onPressed: Get.back, child: const Text('돌아가기')),
          TextButton(
            onPressed: () async {
              final response =
                  await safeRequest(() => MemberRepository().postLogout());

              if (response?.code == 200) {
                await JWTRepository().clearTokens();
                await MemberRepository().clearProfile();

                Get.dialog(
                  const AlertDialog(
                    title: Text('로그아웃 완료'),
                    content: Text('You successfully signed out'),
                  ),
                  barrierDismissible: false,
                );

                Future.delayed(
                  const Duration(milliseconds: 2000),
                  () => Get.offAll(() => LoginEmailPage()),
                );
              }
            },
            child: const Text('로그아웃'),
          ),
        ],
      ),
    );
  }

  void showInquiry() {
    final textEditingController = TextEditingController();
    final text = textEditingController.text.obs;

    textEditingController.addListener(
      () => text.value = textEditingController.text,
    );

    Get.dialog(
      Obx(
        () => AlertDialog(
          title: const Text('문의하기'),
          content: TextField(
            controller: textEditingController,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: '문의 내용을 입력해주세요.',
            ),
            maxLines: 4,
            maxLength: 200,
          ),
          actions: [
            TextButton(onPressed: Get.back, child: const Text('취소')),
            TextButton(
                onPressed: text.value.isNotEmpty
                    ? () async {
                        final response = await MemberRepository().postInquiry(
                          InquiryRequest(content: text.value),
                        );

                        if (response.code == 200) {
                          Get.back();
                          _showInquirySuccessAlert();
                        }
                      }
                    : null,
                child: const Text('보내기')),
          ],
        ),
      ),
      barrierDismissible: false,
    );
  }

  void _showInquirySuccessAlert() {
    Get.dialog(
      const AlertDialog(
        title: Text('문의 완료'),
        content: Text('You successfully inquired problem'),
      ),
      barrierDismissible: false,
    );

    Future.delayed(const Duration(milliseconds: 2000), Get.back);
  }

  void tryChangeNickname(String text) {
    _showConfirmAlert(
      () async {
        final response = await safeRequest(
          () async => ProfileRepository().patchNickname(
            await memberId,
            text,
          ),
        );

        if (response != null && response.code == 409) {
          _showMessageSnackBar(response.message);
        }
      },
    );
  }

  void tryChangeIntroduction(String text) {
    _showConfirmAlert(
      () async {
        final response = await safeRequest(
          () async => ProfileRepository().patchIntroduction(
            await memberId,
            text,
          ),
        );

        if (response != null && response.code != 200) {
          _showMessageSnackBar(response.message);
        }
      },
    );
  }

  void tryChangeLink(SnsType snsType, String text) async {
    _showConfirmAlert(
      () async {
        BaseResponse response;

        switch (snsType) {
          case SnsType.instagram:
            response = await ProfileRepository().patchInstagram(
              await memberId,
              text,
            );
            break;

          case SnsType.github:
            response = await ProfileRepository().patchGithub(
              await memberId,
              text,
            );
            break;

          case SnsType.facebook:
            response = await ProfileRepository().patchFacebook(
              await memberId,
              text,
            );
            break;
        }

        debugPrint((await memberId).toString());
        if (response.code != 200) {
          _showMessageSnackBar(response.message);
        }
      },
    );
  }

  void _showConfirmAlert(Function() onConfirm) {
    Get.dialog(
      AlertDialog(
        content: const Text('저장하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: const Text('취소'),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              onConfirm();
            },
            child: const Text('확인'),
          ),
        ],
      ),
    );
  }

  void _showMessageSnackBar(String message) {
    Get.showSnackbar(
      GetSnackBar(
        message: message,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
