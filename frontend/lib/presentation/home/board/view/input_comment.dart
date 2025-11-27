import 'package:alumni_developer/data/model/post/comment/comment_request.dart';
import 'package:alumni_developer/presentation/home/board/view/input_comment_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InputComment extends StatelessWidget {
  final controller = Get.put(InputCommentController());
  int id;

  InputComment({required this.id});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10.0),
      padding: const EdgeInsets.all(10.0),
      child: Row(
        //텍스트 필드랑 버튼
        children: [
          Expanded(
              child: TextField(
                controller: controller.comment,
                decoration: const InputDecoration(hintText: "댓글을 입력해주세요"),
                onChanged: (comment) {
                  comment = comment.trim();
                  print(controller.comment.text);
                },
              )),
          Padding(
            padding: EdgeInsets.only(left: 8.0),
            child: ObxValue((commentText) {
              return FilledButton(
                onPressed: commentText.isEmpty
                    ? null
                    : () {
                  final request =
                  CommentRequest(content: controller.comment.text);
                  if (controller.type == 'comment') {
                    controller.postComment(id, request);
                  } else {
                    //id가 commentId
                    controller.postRecomment(id, request);
                  }
                },
                child: const Text('등록'),
              );
            }, controller.commentText),
          )
        ],
      ),
    );
  }
}