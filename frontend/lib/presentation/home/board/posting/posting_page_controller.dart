import 'package:alumni_developer/data/model/post/create/posting_request.dart';
import 'package:alumni_developer/data/model/tag/tag_repository.dart';
import 'package:alumni_developer/log_helper.dart';
import 'package:alumni_developer/support/safe_request.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:alumni_developer/data/repository/post_repository.dart';

import '../board_controller.dart';

//이거 글쓰기 페이지 controller임
class PostingPageController extends GetxController {
  final titleController = TextEditingController();
  final contentController = TextEditingController();

  final _postRepository = PostRepository();

  final isEnabledGPT = true.obs;

  @override
  void onInit() {
    super.onInit();
  }

  Future<void> savePost(PostingRequest request) async {
    try {
      final response = await safeRequest(() => _postRepository.posting(request));

      if (response != null && response.code != 200) {
        //성공이 아닌 경우
        Get.snackbar("저장 실패", response.message);
      } else {
        Get.find<BoardController>().fetchAndUpdateArticles();
        Get.back();
      }
    } catch (e) {
      Get.showSnackbar(const GetSnackBar(
        title: '저장 실패',
        message: '알 수 없는 오류가 발생하였습니다',
        duration: Duration(seconds: 2),
      ));
    }
  }
}
