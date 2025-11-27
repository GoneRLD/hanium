import 'package:flutter/material.dart';

//글쓰기/글 수정하기 페이지 양식
class PostingForm extends StatelessWidget {
  final TextEditingController titlecontroller;
  final TextEditingController contentcontroller;

  const PostingForm(
      {required this.titlecontroller, required this.contentcontroller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10.0),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TextFormField(
                    controller: titlecontroller,
                    autovalidateMode: AutovalidateMode.always,
                    validator: (title) {
                      if (title != null) {
                        //null이 아닌데
                        title = title.trim(); //공백제거 하니까 비어있다
                        if (title.isEmpty) {
                          return "제목을 입력하세요";
                        }
                        return null;
                      }
                      //null이면
                      return "제목을 입력하세요";
                    },
                    maxLength: 30,
                    decoration: const InputDecoration(hintText: "제목을 입력하세요"),
                  ),
                  const SizedBox(
                    height: 20.0,
                  ),
                  Container(
                    height: 150.0,
                    child: TextFormField(
                      controller: contentcontroller,
                      autovalidateMode: AutovalidateMode.always,
                      maxLength: 4000,
                      maxLines: 200,
                      validator: (content) {
                        if (content != null) {
                          //null이 아닌데
                          content = content.trim(); //공백제거 하니까 비어있다?
                          if (content.isEmpty) {
                            return "내용을 입력하세요";
                          }
                          //~null || ~empty
                          return null;
                        }
                        //null이면
                        return "내용을 입력하세요";
                      },
                      decoration: const InputDecoration(
                          contentPadding: EdgeInsets.fromLTRB(0, -20, 0, 0),
                          hintText: "내용을 입력하세요"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
