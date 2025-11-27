import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:alumni_developer/data/repository/member_repository.dart';
import 'package:alumni_developer/data/model/member/interest_field/InterestFieldRequest.dart';

class SignUpFieldController extends GetxController {
  final MemberRepository _memberRepository = MemberRepository();

  RxList<Color> buttonColors = RxList<Color>();
  RxList<String> usrInterestField = RxList<String>(); //빈배열 만들기

  RxBool btnable = false.obs;

  final interestFieldList = [
    "Frontend",
    "Backend",
    "모바일 앱",
    "게임 개발",
    "데이터 사이언스",
    "AI",
    "블록체인",
    "디자인",
    "네트워크"
  ];

  @override
  void onInit() {
    for (int i = 0; i < 9; i++) {
      buttonColors.add(Colors.grey);
    }
    super.onInit();
  }

  void changeColor(int index) {
    //grey -> deepPuple, deepPuple -> grey
    buttonColors[index] =
        buttonColors[index] == Colors.grey ? Colors.deepPurple : Colors.grey;
    buttonColors.refresh();
  }

  void setUsrInterestField(int index) {
    if (buttonColors[index] == Colors.deepPurple) {
      usrInterestField.add(interestFieldList[index]);
    } else {
      usrInterestField.remove(interestFieldList[index]);
    }
  }

  Future<void> putInterestField(InterestFieldRequest request) async {
    final response = await _memberRepository.putInterestField(request);
    debugPrint(response.message);
  }

  void setbtnable(List list) {
    if (list.isNotEmpty) {
      btnable.value = true;
    }
  }
}
