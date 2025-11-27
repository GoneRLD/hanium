import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class EditProfileLinkSelectedController extends GetxController {
  final snsType = SnsType.instagram.obs;
  final textEditingController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    snsType.value = Get.arguments['snsType'];
  }

  void save() {
    Get.dialog(
      AlertDialog(
        content: const Text('저장하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('취소'),
          ),
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('확인'),
          ),
        ],
      ),
    );
  }
}

enum SnsType {
  instagram('인스타그램'),
  facebook('페이스북'),
  github('깃허브');

  const SnsType(this.name);

  final String name;
}
