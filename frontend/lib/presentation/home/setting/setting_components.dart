import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget buildBasicSettingScreen({
  required String title,
  required List<Widget> children,
  Color backgroundColor = Colors.white,
  Function()? onBack,
}) {
  return Scaffold(
    backgroundColor: backgroundColor,
    body: SafeArea(
      child: Column(
        children: [
          buildSettingAppBar(title, onBack ?? () => Get.back()),
          ...children,
        ],
      ),
    ),
  );
}

Widget buildSettingAppBar(String title, Function() onBack) {
  return Container(
    color: Colors.white,
    child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: SizedBox(
                  width: 48,
                  height: 48,
                  child: IconButton(
                    onPressed: onBack,
                    icon: const Icon(Icons.arrow_back_ios),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: Text(
                  title,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          height: 0.2,
          color: const Color(0xFF979797),
        ),
      ],
    ),
  );
}

Widget buildSettingMenu({
  bool isShowArrow = true,
  bool topPadding = true,
  required String text,
  required Function() onTap,
}) {
  return Column(
    children: [
      if (topPadding) const SizedBox(height: 24),
      InkWell(
        onTap: onTap,
        child: Ink(
          color: Colors.white,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(text),
                if (isShowArrow) const Icon(Icons.keyboard_arrow_right),
              ],
            ),
          ),
        ),
      )
    ],
  );
}

Widget buildSingleTextField({
  required String caption,
  required String hint,
  int? maxLength,
  TextEditingController? textEditingController,
}) {
  return Column(
    children: [
      Row(
        children: [
          Text(caption,
              style: const TextStyle(fontSize: 14), textAlign: TextAlign.left)
        ],
      ),
      TextField(
        controller: textEditingController,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(0xFF979797),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          border: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFFE8E8E8)),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFFE8E8E8)),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          filled: true,
          fillColor: const Color(0xFFF6F6F6),
          isDense: true,
          contentPadding: const EdgeInsets.all(12),
        ),
        maxLength: maxLength,
      ),
    ],
  );
}

Widget buildMultipleTextField({
  required String caption,
  required String hint,
  int? maxLength,
  TextEditingController? textEditingController,
}) {
  return Column(
    children: [
      Row(
        children: [
          Text(caption,
              style: const TextStyle(fontSize: 14), textAlign: TextAlign.left)
        ],
      ),
      SizedBox(
        height: 140,
        child: TextField(
          expands: true,
          maxLines: null,
          controller: textEditingController,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              color: Color(0xFF979797),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFE8E8E8)),
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFE8E8E8)),
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            filled: true,
            fillColor: const Color(0xFFF6F6F6),
            isDense: true,
            contentPadding: const EdgeInsets.all(12),
          ),
          textAlignVertical: TextAlignVertical.top,
          maxLength: maxLength,
        ),
      ),
    ],
  );
}

Widget buildToggleBox({
  required String title,
  required String description,
  required bool value,
  required Function(bool) onChanged,
}) {
  return SizedBox(
    width: double.infinity,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                ),
              ),
              Text(
                description,
                style: const TextStyle(
                  color: Color(0xFF797980),
                  fontSize: 12,
                ),
              ),
            ],
          ),
          Switch(value: value, onChanged: onChanged),
        ],
      ),
    ),
  );
}

Widget buildSettingConfirmAlert(Function() onConfirm) {
  return AlertDialog(
    content: Text('저장하시겠습니까?'),
    actions: [
      TextButton(
        onPressed: Get.back,
        child: Text('취소'),
      ),
      TextButton(
        onPressed: onConfirm,
        child: Text('확인'),
      ),
    ],
  );
}
