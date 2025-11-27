import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:alumni_developer/data/repository/member_repository.dart';
import 'package:alumni_developer/data/model/member/profile_image/profile_image_request.dart';
import 'dart:io';

class SignUpProfileController extends GetxController {
  final MemberRepository _memberRepository = MemberRepository();

  RxString selectedImagePath = ''.obs;

  var btnable = false;

  @override
  void onInit() {
    super.onInit();
  }

  Future<ProfileImageRequest?> getImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      //이미지 선택이 일어난 경우, 이미지 경로 알려주기
      selectedImagePath.value = image.path.toString();
      final sendImage = File(image.path);
      final imageReq = ProfileImageRequest(image: sendImage); //요청 데이터 생성
      return imageReq;
    } else {
      const GetSnackBar(
        title: '사진 선택 안됨',
        message: '사진이 선택되지 않았습니다.',
        duration: Duration(seconds: 2),
      );
      return null;
    }
  }

  void setEnabledButton(bool value) {
    btnable = value;
  }

  //나중에 사용자 프로필에서도 재사용할 것
  Future<void> postProfileImage(ProfileImageRequest request) async {
    final response = await _memberRepository.postProfileImage(request);
    debugPrint(response.message);
    switch (response.code) {
      case 413:
        Get.showSnackbar(
          const GetSnackBar(
            title: '업로드 오류',
            message: '이미지 용량이 큽니다',
            duration: Duration(seconds: 2),
          ),
        );
        break;
      case 401:
        Get.showSnackbar(
          const GetSnackBar(
            title: '업로드 오류',
            message: '로그인이 필요합니다.',
            duration: Duration(seconds: 2),
          ),
        );
        break;
      case 500:
        Get.showSnackbar(
          const GetSnackBar(
            title: '업로드 오류',
            message: '인터넷 연결을 확인해주세요.',
            duration: Duration(seconds: 2),
          ),
        );
        break;
      case 400:
        Get.showSnackbar(
          const GetSnackBar(
            title: '업로드 오류',
            message: '다시 시도해주세요',
            duration: Duration(seconds: 2),
          ),
        );
    }
  }
}
