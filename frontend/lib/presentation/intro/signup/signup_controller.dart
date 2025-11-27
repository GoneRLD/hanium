import 'package:alumni_developer/data/repository/member_repository.dart';
import 'package:alumni_developer/presentation/intro/signup/info/signup_info_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  final isAllAgree = false.obs;

  final RxList<Terms> termsList = RxList<Terms>();

  @override
  void onInit() {
    _init();
    super.onInit();
  }

  void _init() async {
    _getAndUpdateTerms();
    termsList.listen((terms) {
      isAllAgree.value =
          terms.isNotEmpty && terms.every((element) => element.isAgree);
    });
  }

  void _getAndUpdateTerms() async {
    try {
      final response = await MemberRepository().getTerms();
      termsList.value = response.data
          .map(
            (terms) => Terms(
              title: terms.title,
              content: terms.content,
              isAgree: false,
            ),
          )
          .toList();
    } catch (e) {
      Get.dialog(
        AlertDialog(
          title: const Text('인터넷 연결 오류'),
          content: const Text('인터넷 연결을 확인해주세요.'),
          actions: [
            TextButton(
              onPressed: () {
                Get.back();
                _getAndUpdateTerms();
              },
              child: const Text('다시 시도'),
            ),
          ],
        ),
        barrierDismissible: false,
      );
    }
  }

  void changeAgree(index, isAgree) {
    termsList.value[index] = termsList.value[index].copyWith(isAgree: isAgree);
    termsList.refresh();
  }

  void changeAllAgree(isAgree) {
    termsList.value = termsList.value
        .map((terms) => terms.copyWith(isAgree: isAgree))
        .toList();
  }

  Function()? next() {
    if (isAllAgree.value) {
      return () => Get.to(() => SignUpInfoPage(), arguments: [
            {'email': Get.arguments['email']},
            {'allAgree': isAllAgree.value} //req에 필요한 데이터 2개 전달
          ]);
    } else {
      return null;
    }
  }
}

class Terms {
  final String title;
  final String content;
  final bool isAgree;

  Terms({
    required this.title,
    required this.content,
    required this.isAgree,
  });

  Terms copyWith({
    String? title,
    String? content,
    bool? isAgree,
  }) =>
      Terms(
        title: title ?? this.title,
        content: content ?? this.content,
        isAgree: isAgree ?? this.isAgree,
      );
}
