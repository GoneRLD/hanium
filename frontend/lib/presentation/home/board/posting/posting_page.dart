import 'package:alumni_developer/colors.dart';
import 'package:alumni_developer/data/model/post/create/posting_request.dart';
import 'package:alumni_developer/data/repository/jwt_repository.dart';
import 'package:alumni_developer/log_helper.dart';
import 'package:alumni_developer/presentation/home/board/board_type.dart';
import 'package:alumni_developer/presentation/home/board/component/posting_form/form_controller/hashtagform_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../component/posting_form/hashtagform.dart';
import '../component/posting_form/posting_form.dart';
import 'posting_page_controller.dart';

class PostingPage extends StatelessWidget {
  late int boardId = Get.arguments['boardId']; //두 번 쓰니까 그냥 변수에 받아두자

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PostingPageController());
    final hashtag = Get.put(HashtagFormController());

    final key = GlobalKey<FormState>();
    //final HashtagController hashtagController = Get.put(HashtagController());

    return Scaffold(
        appBar: AppBar(
          title: const Text("게시글 작성"),
          backgroundColor: mainColor,
          actions: <Widget>[
            Row(
              children: [
                if (boardId == BoardType.techQNA.id)
                  Row(
                    children: [
                      ObxValue((isEnabledGPT) =>
                          Checkbox(
                            value: isEnabledGPT.value,
                            onChanged: (value) {
                              if (value != null) {
                                controller.isEnabledGPT.value = value;
                              }
                            },
                            activeColor: Colors.white,
                            checkColor: mainColor,
                          ), controller.isEnabledGPT),
                      const Text('GPT 답변 받기'),
                      const SizedBox(
                        width: 16,
                      ),
                    ],
                  ),
                FilledButton(
                    onPressed: () {
                      if (key.currentState!.validate()) {
                        LogHelper.print("WRITE BOARDID: $boardId");

                        final postingReq = PostingRequest(
                            boardId: boardId,
                            title: controller.titleController.text,
                            content: controller.contentController.text,
                            hashTag: hashtag.enteredHashtags,
                            isEnabledGPT: controller.isEnabledGPT.value);
                        //요청하기
                        controller.savePost(postingReq);
                      } else {
                        Get.showSnackbar(const GetSnackBar(
                          title: '저장 실패',
                          message: '제목, 내용을 입력해주세요',
                          duration: Duration(seconds: 2),
                        ));
                      }
                    },
                    style: ButtonStyle(
                      backgroundColor:
                      MaterialStateProperty.all<Color>(Colors.white),
                    ),
                    child: const Text('완료', style: TextStyle(color: mainColor)))
              ],
            )
          ],
        ),
        body: Column(
          children: [
            Expanded(
                child: Form(
                  key: key,
                  child: PostingForm(
                    titlecontroller: controller.titleController,
                    contentcontroller: controller.contentController,
                  ),
                )),
            //기술QnA에서 넘어왔을 때만 보여줌
            Expanded(
                child: boardId == 3
                    ? Padding(
                  padding: EdgeInsets.all(10.0),
                  child: HashtagForm(),
                )
                    : SizedBox()),
          ],
        ));
  }
}
