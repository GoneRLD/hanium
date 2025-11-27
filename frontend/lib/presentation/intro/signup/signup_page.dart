import 'package:alumni_developer/colors.dart';
import 'package:alumni_developer/presentation/intro/signup/signup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignUpController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up'),
        backgroundColor: mainColor,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '약관 동의',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.black, fontWeight: FontWeight.bold),
              ),
              Obx(
                () => Column(
                  children: [
                    _buildCheckBox(
                      '아래 약관에 모두 동의합니다.',
                      controller.isAllAgree.value,
                      controller.changeAllAgree,
                    ),
                    const Divider(thickness: 1),
                    Row(
                      children: [
                        Expanded(
                          child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: controller.termsList.length,
                            itemBuilder: (BuildContext context, int index) {
                              return _buildTerms(
                                controller.termsList[index].title,
                                controller.termsList[index].content,
                                controller.termsList[index].isAgree,
                                (value) {
                                  controller.changeAgree(index, value);
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton(
                            onPressed: controller.next(),
                            child: const Text('다음'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: mainColor,
                            )
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCheckBox(
    String title,
    bool isAgree,
    Function(bool?) onChanged,
  ) =>
      Transform.translate(
        offset: const Offset(-12, 0),
        child: Row(
          children: [
            Checkbox(
              value: isAgree,
              onChanged: onChanged,
              focusColor: Colors.white,
              activeColor: mainColor,
            ),
            Text(title),
          ],
        ),
      );

  Widget _buildTerms(
    String title,
    String content,
    bool isAgree,
    Function(bool?) onChanged,
  ) {
    return Column(
      children: [
        _buildCheckBox(title, isAgree, onChanged),
        SizedBox(
          width: double.infinity,
          height: 136,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black12,
              border: Border.all(color: Colors.black38),
              borderRadius: BorderRadius.circular(8),
            ),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Text(content),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
