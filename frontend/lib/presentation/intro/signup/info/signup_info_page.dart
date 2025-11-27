import 'package:alumni_developer/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'signup_info_controller.dart';

class SignUpInfoPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final SignUpInfoController controller = Get.put(SignUpInfoController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up'),
        backgroundColor: mainColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    '추가 정보',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.black, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 80.0,
                  ),
                  const Text(
                    '입학년도',
                  ),
                  SizedBox(
                    height: 10.0,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Obx(
                          () => DropdownButton(
                            hint: Text('입학년도를 선택하세요'),
                            value: controller.selectedYear.value,
                            onChanged: (value) {
                              // items 의 DropdownMenuItem 의 value 반환
                              controller.selectedYear(value);
                            },
                            isExpanded: true,
                            items: controller.years
                                .map(
                                  (menu) => DropdownMenuItem(
                                    value: menu,
                                    child: Text(menu.toString()),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 60.0,
                  ),
                  const Text('학과'),
                  Row(
                    children: [
                      Expanded(
                          child: TextField(
                        onChanged: (String text) {
                          text = text.trim();
                          if (text.isNotEmpty) {
                            controller.setEnabledButton(true);
                          } else {
                            controller.setEnabledButton(false);
                          }
                        },
                        controller: controller.major,
                        decoration:
                            const InputDecoration(hintText: '학과를 입력하세요', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: mainColor))),
                      )),
                    ],
                  ),
                  SizedBox(
                    height: 80.0,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: ObxValue(
                          (res) => ElevatedButton(
                            onPressed: controller.next(),
                            child: const Text('다음'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: mainColor,
                            ),
                          ),
                          controller.btnable,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
