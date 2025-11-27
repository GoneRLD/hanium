import 'package:alumni_developer/presentation/home/board/view/view_controller.dart';
import 'package:alumni_developer/support/safe_request.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/model/post/comment/comment_request.dart';
import '../../../../data/repository/post_repository.dart';

//입력값 검증, 댓글 전송과 예외처리 (+금칙어 적용)
class InputCommentController extends GetxController {
  TextEditingController comment = TextEditingController();

  final _postRepository = PostRepository();

  var type = 'comment'; //기본값

  final commentText = ''.obs;

  @override
  void onInit() {
    super.onInit();
    comment.addListener(() {
      commentText.value = comment.text;
    });
  }

  Future<void> postComment(int postId, CommentRequest request) async {
    try {
      final response =
          await safeRequest(() => _postRepository.postComment(postId, request));

      if (response != null && response.code == 200) {
        //성공
        comment.clear(); //작성한 텍스트 텍스트 필드에서 지우기
        Get.find<ViewController>(tag: postId.toString()).refreshView();
        // Get.snackbar("저장 성공", response.message);
      } else {
        switch (response!.code) {
          case 400:
            Get.snackbar("저장 실패", "게시글이 존재하지 않거나 저장하는데 문제가 발생하였습니다.");
            break;
          case 401:
            Get.snackbar("저장 실패", "다시 로그인해주세요");
            break;
          default:
            Get.snackbar("저장 실패", response.message);
            break;
        }
      }
    } catch (e) {
      Get.showSnackbar(const GetSnackBar(
        title: '저장 실패',
        message: '알 수 없는 오류가 발생하였습니다',
        duration: Duration(seconds: 2),
      ));
    }
  }

  Future<void> postRecomment(int commentId, CommentRequest request) async {
    try {
      final response = await safeRequest(
          () => _postRepository.postRecomment(commentId, request));

      if (response!.code == 200) {
        //성공
        comment.clear(); //작성한 텍스트 텍스트 필드에서 지우기
        Get.snackbar("저장 성공", response.message);
      } else {
        switch (response.code) {
          case 400:
            Get.snackbar("저장 실패", "게시글이 존재하지 않거나 저장하는데 문제가 발생하였습니다.");
            break;
          case 401:
            Get.snackbar("저장 실패", "다시 로그인해주세요");
            break;
          default:
            Get.snackbar("저장 실패", response.message);
            break;
        }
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
