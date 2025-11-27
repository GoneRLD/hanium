import 'package:alumni_developer/log_helper.dart';
import 'package:alumni_developer/presentation/home/board/view/view_controller.dart';
import 'package:alumni_developer/presentation/home/home_controller.dart';
import 'package:alumni_developer/support/safe_request.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/model/post/edit/post_edit_request.dart';
import '../../../../data/repository/post_repository.dart';
import '../board_controller.dart';

class EditPageController extends GetxController {
  final titleController = TextEditingController();
  final contentController = TextEditingController();

  final _postRepository = PostRepository();

  @override
  void onInit() {
    super.onInit();
  }

  Future<void> editPost(int postId, PostEditRequest request) async {
    try {
      final response = await safeRequest(() => _postRepository.editArticle(postId, request));

      if (response != null && response.code != 200) {
        //성공이 아닌 경우
        Get.snackbar("저장 실패", response.message);
      } else {
        Get.find<ViewController>(tag: postId.toString()).refreshView();
        Get.find<HomeController>().fetch();
        // Get.find<HomeController>(tag: postId.toString()).refresh();
        Get.back();
      }
    } catch (e) {
      LogHelper.print(e);
      Get.showSnackbar(const GetSnackBar(
        title: '저장 실패',
        message: '알 수 없는 오류가 발생하였습니다',
        duration: Duration(seconds: 2),
      ));
    }
  }
}
