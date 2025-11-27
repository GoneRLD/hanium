import 'package:alumni_developer/presentation/home/board/view/input_comment_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../colors.dart';
import '../../../../data/model/post/comment.dart';

class CommentView extends StatelessWidget {
  CommentView({
    required this.focusNode,
    required this.commentList,
    required this.commentIsLiked,
    required this.liked,
    required this.commentLiked,
    required this.recommentLiked,
    required this.deleteRecomment,
  });

  // final ViewController controller;
  final FocusNode focusNode;
  final List<Comment> commentList;
  final List<List<bool>> commentIsLiked;
  final Function(int, int) liked;
  final Function(int) commentLiked;
  final Function(int) recommentLiked;
  final Function(int) deleteRecomment;

  final commentTime = DateTime(2023, 08, 18, 17, 30)
      .difference(DateTime.now())
      .inHours; //??댓글 작성 시간 api문서에 없음

  @override
  Widget build(BuildContext context) {
    // final controller = Get.put(ViewController(), tag: 'comment view');
    final inputComment = Get.put(InputCommentController(), tag: 'comment view');

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: commentList.length,
            //안넘어왔을때 예외처리
            itemBuilder: (context, commentIndex) {
              final comment = commentList[commentIndex];
              final writer = comment.writer;
              final imagePath = commentList[commentIndex].writer.imagePath;

              return Container(
                margin: const EdgeInsets.only(top: 4.0),
                //padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: EdgeInsets.all(4.0),
                          child: imagePath != null
                              ? CircleAvatar(
                                  backgroundImage: NetworkImage(imagePath),
                                )
                              : const CircleAvatar(
                                  foregroundColor: Colors.white,
                                  backgroundColor: mainColor,
                                  child: Icon(Icons.person),
                                ),
                        ),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(4.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(2.0),
                                  child: Text(
                                    writer.nickname,
                                    textAlign: TextAlign.start,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(2.0),
                                  child: Text(
                                    comment.content,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(2.0),
                                  child: Row(
                                    children: [
                                      Text(
                                        '$commentTime분전',
                                        style: const TextStyle(
                                            color: Colors.black45,
                                            fontSize: 13),
                                      ),
                                      const SizedBox(
                                        width: 5.0,
                                      ),
                                      IconButton(
                                        iconSize: 15,
                                        padding:
                                            EdgeInsets.fromLTRB(0, 0, 2, 0),
                                        constraints: BoxConstraints(),
                                        onPressed: () {
                                          liked(commentIndex, 0);
                                          commentLiked(comment.id);
                                        },
                                        icon: commentIsLiked[commentIndex][0]
                                            ? const Icon(Icons.favorite,
                                                color: Colors.red)
                                            : const Icon(
                                                Icons.favorite_border,
                                                color: Colors.black,
                                              ),
                                      ),
                                      Text('${comment.likes}'),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.fromLTRB(30.0, 0.0, 0.0, 30.0),
                          padding: EdgeInsets.fromLTRB(30.0, 0.0, 0.0, 30.0),
                          child: PopupMenuButton(
                            itemBuilder: (context) => [
                              //TODO jwt토큰 작업 시 토큰 인증된 사용자 제외하고 '삭제' -> '사용자 신고'로 보이게 해야함
                              PopupMenuItem(child: Text('대댓글 작성')),
                              PopupMenuItem(child: Text('삭제'))
                              //: PopupMenuItem(child: Text('신고'))
                            ],
                            //TODO onselected() {}
                          ),
                        )
                      ],
                    ),
                    ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: comment.recommentList?.length,
                        itemBuilder: (content, recommentIndex) {
                          final recommentList = comment.recommentList ?? [];
                          final recomment = recommentList[recommentIndex];
                          final recommentWriter =
                              recommentList[recommentIndex].writer;
                          final recommentWriterImagePath =
                              recommentWriter.imagePath;

                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const SizedBox(
                                width: 30.0,
                              ),
                              Padding(
                                padding: EdgeInsets.all(4.0),
                                child: recommentWriterImagePath != null
                                    ? CircleAvatar(
                                        backgroundImage: NetworkImage(
                                            recommentWriterImagePath),
                                      )
                                    : const CircleAvatar(
                                        foregroundColor: Colors.white,
                                        backgroundColor: mainColor,
                                        child: Icon(Icons.person),
                                      ),
                              ),
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(2.0),
                                        child: Text(
                                          '$recomment',
                                          textAlign: TextAlign.start,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(2.0),
                                        child: Text(
                                          recomment.content,
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.all(2.0),
                                        child: Row(
                                          children: [
                                            Text(
                                              '$commentTime분전',
                                              style: const TextStyle(
                                                  color: Colors.black45,
                                                  fontSize: 13),
                                            ),
                                            const SizedBox(
                                              width: 5.0,
                                            ),
                                            IconButton(
                                              iconSize: 15,
                                              padding:
                                                  const EdgeInsets.fromLTRB(
                                                      0, 0, 2, 0),
                                              constraints:
                                                  const BoxConstraints(),
                                              onPressed: () {
                                                liked(commentIndex,
                                                    recommentIndex + 1);
                                                recommentLiked(recomment.id);
                                              },
                                              icon: commentIsLiked[commentIndex]
                                                      [recommentIndex + 1]
                                                  ? const Icon(Icons.favorite,
                                                      color: Colors.red)
                                                  : const Icon(
                                                      Icons.favorite_border,
                                                      color: Colors.black,
                                                    ),
                                            ),
                                            Text('${recomment.likes}'),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                margin:
                                    EdgeInsets.fromLTRB(30.0, 0.0, 0.0, 30.0),
                                padding:
                                    EdgeInsets.fromLTRB(30.0, 0.0, 0.0, 30.0),
                                child: PopupMenuButton(
                                    itemBuilder: (context) => [
                                          const PopupMenuItem(
                                              child: Text('대댓글 작성'),
                                              value: "post recomment"),
                                          const PopupMenuItem(
                                              child: Text('삭제'),
                                              value: "delete")
                                        ],
                                    onSelected: (value) {
                                      switch (value) {
                                        case "delete":
                                          Get.dialog(
                                            AlertDialog(
                                              title: const Text('삭제하시겠습니까?'),
                                              actions: [
                                                TextButton(
                                                    onPressed: Get.back,
                                                    child: const Text('취소')),
                                                TextButton(
                                                    onPressed: () {
                                                      deleteRecomment(
                                                          recommentIndex);
                                                    },
                                                    child: const Text('확인')),
                                              ],
                                            ),
                                          );
                                          break;
                                        case "post recomment":
                                          //텍스트 필드로 가기
                                          FocusScope.of(context)
                                              .requestFocus(focusNode);
                                          inputComment.type = 're';
                                      }
                                    }),
                              )
                            ],
                          );
                        })
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
