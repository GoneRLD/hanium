import 'dart:async';

import 'package:alumni_developer/data/model/post/comment.dart';
import 'package:alumni_developer/data/repository/post_repository.dart';
import 'package:alumni_developer/log_helper.dart';
import 'package:alumni_developer/presentation/home/board/board_type.dart';
import 'package:alumni_developer/support/safe_request.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/model/post/view/view_response.dart';
import '../board_controller.dart';

class ViewController extends GetxController {
  final viewResponse = Rx<ViewResponse?>(null);

  late BoardType boardType;
  late int postId;

  FocusNode focusNode = FocusNode();

  //댓글 좋아요에 쓰려고 했는데 아니 이러면 하트 하나만 눌러도 싹 다 같이 눌라겠네?
  //RxBool like = false.obs;
  RxList<RxList<bool>> commentIsLiked = RxList<RxList<bool>>();

  //view 그리는데 필요한 변수목록
  final comments = 0.obs;

  // final commentList = [].obs;

  //TODO 댓글,대댓글 생성시간 API 추가되면 이것도 추가로 받기

  late final commentList = Rx<List<Comment>?>(null)
    ..bindStream(viewResponse.map((data) => data?.data.commentList));

  @override
  void onInit() {
    _init();
    super.onInit();
  }

  void _init() async {
    if (Get.arguments != null &&
        Get.arguments['boardId'] != null &&
        Get.arguments['postId'] != null) {
      boardType = BoardType.values.elementAt(Get.arguments['boardId'] - 1);
      postId = Get.arguments['postId'];
      _fetchView(postId);
    } else {
      Future.delayed(const Duration(), () {
        Get.back();
      });
    }
  }

  void refreshView() {
    LogHelper.print("refreshView");
    _fetchView(postId);
  }

  void _fetchView(int postId) async {
    viewResponse.value = await safeRequest(() => PostRepository().view(postId));

    final commentList = viewResponse.value?.data.commentList;
    if (commentList == null) {
      commentIsLiked.clear();
      return;
    }

    if (viewResponse.value != null) {
      for (int i = 0; i < commentList.length; i++) {
        //1번 댓글 -> 2번 댓글 -> 3번 댓글 -> 4번 댓글
        RxList<bool> recommentIsLiked = RxList<bool>(); // 새로운 행 생성
        for (Comment comment in commentList) {
          for (int k = 0; k <= (comment.recommentList?.length ?? 0); k++) {
            //1번 댓글의 1번 대댓글 -> 1번 댓글의 2번 대댓글, 0번은 원 댓글
            recommentIsLiked.add(false);
          }
        }
        commentIsLiked.add(recommentIsLiked);
      }
    }
    LogHelper.print("SUCCESS");
  }

  void setCommentIsLiked() {}

  void deletePost() async {
    try {
      final response =
          await safeRequest(() => PostRepository().deleteArticle(postId));
      if (response?.code == 200) {
        Get.find<BoardController>().fetchAndUpdateArticles();
        Get.back();
        Get.back();
      } else if (response != null) {
        Get.snackbar('삭제 실패', response.message);
      } else {
        Get.back();
        Get.showSnackbar(const GetSnackBar(
          title: '삭제 실패',
          message: '인터넷 연결 상태를 확인해주세요.',
          duration: Duration(seconds: 2),
        ));
      }
    } catch (e) {
      Get.back();
      Get.showSnackbar(const GetSnackBar(
        title: '삭제 실패',
        message: '인터넷 연결 상태를 확인해주세요.',
        duration: Duration(seconds: 2),
      ));
    }
  }

  //좋아요 컨트롤
  void liked(int commentIndex, int recommentIndex) {
    commentIsLiked[commentIndex][recommentIndex]
        ? commentIsLiked[commentIndex][recommentIndex] = false
        : commentIsLiked[commentIndex][recommentIndex] = true;
  }

  void deleteComment(int commentId) async {
    try {
      final response =
          await safeRequest(() => PostRepository().deleteComment(commentId));
      if (response?.code == 200) {
        //여기다가 뭐하지
      } else {
        Get.snackbar('삭제 실패', response!.message);
      }
    } catch (e) {
      Get.snackbar('삭제 실패', e.toString());
    }
  }

  void deleteRecomment(int recommentId) async {
    try {
      final response = await safeRequest(
          () => PostRepository().deleteRecomment(recommentId));
      if (response!.code == 200) {
        //여기다가 뭐하지
      } else {
        Get.snackbar('삭제 실패', response.message);
      }
    } catch (e) {
      Get.snackbar('삭제 실패', e.toString());
    }
  }

  void commentLiked(int commentId) async {
    try {
      final response =
          await safeRequest(() => PostRepository().commentLiked(commentId));
      if (response!.code == 200) {
        refreshView();
      } else {
        Get.snackbar('잠시 후 다시 시도해주세요', response!.message);
      }
    } catch (e) {
      Get.snackbar('잠시 후 다시 시도해주세요', e.toString());
    }
  }

  void recommentLiked(int recommentId) async {
    try {
      final response =
          await safeRequest(() => PostRepository().recommentLiked(recommentId));
      if (response!.code == 200) {
        //여기다가 뭐하지 Get.snackbar('~~님의 대댓글에 좋아요 완료', response.message);
      } else {
        Get.snackbar('잠시 후 다시 시도해주세요', response.message);
      }
    } catch (e) {
      Get.snackbar('잠시 후 다시 시도해주세요', e.toString());
    }
  }
}
