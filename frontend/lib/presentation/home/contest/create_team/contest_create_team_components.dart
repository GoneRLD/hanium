import 'package:alumni_developer/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ContestCreateTeamPageComponents {
  static final instance = ContestCreateTeamPageComponents._();

  ContestCreateTeamPageComponents._();

  factory ContestCreateTeamPageComponents() => instance;

  Widget buildHeader({
    required String title,
    required String actionText,
    required Function() onBackPressed,
    required Function() onAction,
  }) =>
      Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: onBackPressed,
                      borderRadius: BorderRadius.circular(100),
                      child: Ink(
                        child: const Padding(
                          padding: EdgeInsets.all(8),
                          child: Icon(Icons.arrow_back),
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
                InkWell(
                  onTap: onAction,
                  borderRadius: BorderRadius.circular(100),
                  child: Ink(
                    decoration: BoxDecoration(
                      color: mainColor,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      child: Text(
                        actionText,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(color: Color(0xFF979797), height: 1),
        ],
      );

  Widget _buildLayer(String key, Widget inputWidget) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 0),
              child: Row(
                children: [
                  Text(
                    key,
                    style: const TextStyle(
                        color: Color(0xFFBDBDBD),
                        fontSize: 16,
                        fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 8),
                  inputWidget,
                ],
              ),
            ),
            Container(
              color: const Color(0xFFC8C8C8),
              width: double.infinity,
              height: 1,
            ),
            const SizedBox(width: 8),
          ],
        ),
      );

  Widget buildTextField(String key,
      {required int maxLength, required Function(String) onValueChanged}) {
    final controller = TextEditingController();
    controller.addListener(() => onValueChanged(controller.text));

    return _buildLayer(
      key,
      Expanded(
        child: TextField(
          controller: controller,
          decoration: const InputDecoration(
            border: InputBorder.none,
            contentPadding: EdgeInsets.fromLTRB(0, 4, 0, 0),
          ),
          style: const TextStyle(color: Colors.black, fontSize: 16),
          inputFormatters: [
            LengthLimitingTextInputFormatter(maxLength),
          ],
        ),
      ),
    );
  }

  Widget buildDropdownCount(String key,
      {required Function(int) onValueChanged}) {
    ValueNotifier<int> valueNotifier = ValueNotifier(1);
    final items = List.generate(20, (index) => index + 1);

    return ValueListenableBuilder(
      valueListenable: valueNotifier,
      builder: (BuildContext context, int value, Widget? child) {
        return _buildLayer(
          key,
          DropdownButton(
              items: items
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Text(e.toString()),
                    ),
                  )
                  .toList(),
              value: value,
              underline: Container(),
              padding: const EdgeInsets.fromLTRB(0, 4, 0, 0),
              onChanged: (_value) {
                if (_value != null) {
                  valueNotifier.value = _value;
                  onValueChanged(_value);
                }
              }),
        );
      },
      child: Container(),
    );
  }

  Widget buildTextArea(
    String hint, {
    required Function(String) onValueChanged,
  }) {
    final controller = TextEditingController();
    controller.addListener(() => onValueChanged(controller.text));

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      child: TextField(
        controller: controller,
        decoration: const InputDecoration(
          hintText: '내용 입력',
          hintStyle: TextStyle(
            color: Color(0xFFBDBDBD),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.fromLTRB(0, 4, 0, 0),
        ),
        style: const TextStyle(color: Colors.black, fontSize: 16),
        maxLines: 10,
        inputFormatters: [
          LengthLimitingTextInputFormatter(4000),
        ],
      ),
    );
  }
}
