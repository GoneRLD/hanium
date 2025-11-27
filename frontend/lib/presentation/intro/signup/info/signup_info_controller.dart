import 'package:alumni_developer/log_helper.dart';
import 'package:alumni_developer/presentation/intro/hell_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:alumni_developer/presentation/intro/signup/nickname/signup_nickname_page.dart';

class SignUpInfoController extends GetxController {
  //입학년도
  static SignUpInfoController get to => Get.find();

  final major = TextEditingController();

  //버튼 활성화 여부
  final btnable = false.obs;

  Rx<int> selectedYear = Rx<int>(1961);
  final List<int> years =
      List<int>.generate(DateTime.now().year - 1960, (index) => 1961 + index);

  @override
  void onInit() {
    super.onInit();
  }

  Function()? next() {
    if (btnable.value) {
      var infopageData = <String, Object>{
        'email': Get.arguments[0]['email'],
        'allAgree': Get.arguments[1]['allAgree'],
        'classOf': selectedYear.string,
        'major': major.text
      };
      print(infopageData);
      HellStorage().email = Get.arguments[0]['email'];
      HellStorage().classOf = selectedYear.string;
      HellStorage().major = major.text;

      return () {
        Get.to(() => SignUpNicknamePage());
      };
    } else {
      return null;
    }
  }

  //버튼 비활성화
  void setEnabledButton(bool value) {
    btnable.value = value;
  }
}
