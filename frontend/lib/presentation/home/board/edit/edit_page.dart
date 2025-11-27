import 'package:alumni_developer/colors.dart';
import 'package:alumni_developer/log_helper.dart';
import 'package:alumni_developer/presentation/home/board/component/posting_form/form_controller/hashtagform_controller.dart';
import 'package:alumni_developer/presentation/home/board/edit/edit_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/model/post/edit/post_edit_request.dart';
import '../component/posting_form/hashtagform.dart';
import '../component/posting_form/posting_form.dart';

class EditPage extends StatelessWidget {
  late int postId = Get.arguments['postId'];

  @override
  Widget build(BuildContext context) {
    final key = GlobalKey<FormState>();

    final controller = Get.put(EditPageController());
    final hashtag = Get.put(HashtagFormController());

    controller.titleController.text = Get.arguments['title'];
    controller.contentController.text = Get.arguments['content'];
    hashtag.enteredHashtags.value = Get.arguments['tags'] ?? [];

    return Scaffold(
        appBar: AppBar(
          title: Text("게시글 작성"),
          backgroundColor: mainColor,
          actions: <Widget>[
            FilledButton(
                onPressed: () {
                  if (key.currentState!.validate()) {
                    final editReq = PostEditRequest(
                        title: controller.titleController.text,
                        content: controller.contentController.text,
                        hashtags: hashtag.enteredHashtags);

                    controller.editPost(postId, editReq);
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
                child: const Text('완료', style: TextStyle(color: mainColor),))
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
            Expanded(
                child: Get.arguments['boardId'] == 3
                    ? Padding(
                        padding: EdgeInsets.all(10.0),
                        child: HashtagForm(),
                      )
                    : SizedBox(
                        height: 1.0,
                      )),
          ],
        ));
  }
}
