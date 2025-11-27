import 'package:alumni_developer/colors.dart';
import 'package:alumni_developer/data/model/member/interest_field/InterestFieldRequest.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../home/home_page.dart';
import '../../../home/main_page.dart';
import 'signup_field_controller.dart';

class SignUpFieldPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final profileImageReq = Get.arguments;

    final SignUpFieldController controller = Get.put(SignUpFieldController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up'),
        backgroundColor: mainColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
            padding: const EdgeInsets.all(16),
            child: Obx(
              () => Column(
                children: <Widget>[
                  Text(
                    '관심분야 설정하기',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.grey, fontWeight: FontWeight.normal),
                  ),
                  SizedBox(
                    height: 20.0,
                  ),
                  SizedBox(
                      height: 150,
                      width: 400,
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            childAspectRatio: 3.0,
                            mainAxisSpacing: 15,
                            crossAxisSpacing: 15),
                        itemBuilder: (context, index) {
                          return FilledButton(
                            onPressed: () {
                              //버튼 클릭이 발생할 때마다
                              controller.changeColor(index); //색깔 바꿔주고
                              controller
                                  .setUsrInterestField(index); //색깔에 따라서 리스트 재정의
                              controller.setbtnable(
                                  controller.usrInterestField.toList());
                              //.value로 접근하면 경고 떠서 이렇게 작성해봄
                            },
                            style: FilledButton.styleFrom(
                              backgroundColor:
                                  controller.buttonColors.value[index],
                            ),
                            child: Text(controller.interestFieldList[index]),
                          );
                        },
                        itemCount: controller.buttonColors.value.length,
                      )),
                  SizedBox(
                    height: 10.0,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton(
                            onPressed: controller.btnable.value
                                ? () {
                                    final request = InterestFieldRequest(
                                        data: controller.usrInterestField
                                            .toList());
                                    controller.putInterestField(request);
                                    Get.to(() => MainPage());
                                  }
                                : null,
                            child: Text('저장'),
                            style: FilledButton.styleFrom(
                                backgroundColor: mainColor)),
                      ),
                    ],
                  ),
                  TextButton(
                      onPressed: () {
                        Get.to(() => MainPage());
                      },
                      style: TextButton.styleFrom(foregroundColor: Colors.grey),
                      child: Text('Skip for now')),
                ],
              ),
            )),
      ),
    );
  }
}
