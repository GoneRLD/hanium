import 'package:alumni_developer/colors.dart';
import 'package:alumni_developer/presentation/home/board/component/posting_form/form_controller/hashtagform_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HashtagForm extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HashtagFormController());

    return Column(
      children: [
        Autocomplete<String>(
          optionsBuilder: (TextEditingValue textEditingValue) {
            final enteredText = textEditingValue.text.toLowerCase();
            if (enteredText.isEmpty) {
              return const Iterable<String>.empty();
            }
            final matchedOptions = controller.hashtagList.where((option) {
              return option.toLowerCase().contains(enteredText);
            });

            return matchedOptions.isNotEmpty ? matchedOptions : [enteredText];
          },
          onSelected: (String selection) {
            final selectedIndex = controller.hashtagList.indexOf(selection);
            if (selectedIndex != -1) {
              if (controller.enteredHashtags.length >= 5) {
                Get.snackbar(
                  "알림",
                  "해시태그는 최대 5개까지 설정 가능합니다.",
                  snackPosition: SnackPosition.BOTTOM,
                );
                return;
              }
              controller.setEnterdHashtags(selectedIndex);
            }
          },
        ),
        Expanded(
          child: Obx(() {
            final hashtagController = Get.find<HashtagFormController>();
            return ListView.builder(
              scrollDirection: Axis.horizontal, // 가로 방향으로 스크롤
              itemCount: hashtagController.enteredHashtags.length,
              itemBuilder: (context, index) {
                final enteredString = hashtagController.enteredHashtags[index];
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.0),
                  child: Chip(
                    label: Text(
                      enteredString,
                      style: const TextStyle(
                          color: mainColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600),
                    ),
                    onDeleted: () {
                      // 해당 요소 삭제
                      hashtagController.removeHashtag(enteredString);
                    },
                    deleteIcon: Icon(Icons.cancel),
                    backgroundColor: Colors.white,
                    shape: const StadiumBorder(
                        side: BorderSide(color: Color(0xFF979797))),
                    visualDensity: const VisualDensity(
                        horizontal: -4, vertical: -4), //칩 디자인 추가
                    deleteButtonTooltipMessage: '삭제',
                  ),
                );
              },
            );
          }),
        ),
      ],
    );
  }
}
