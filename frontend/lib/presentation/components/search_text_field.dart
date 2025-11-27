import 'package:flutter/material.dart';

Widget buildSearchTextField({
  TextEditingController? controller,
  FocusNode? focusNode,
  String hintText = '',
  bool readOnly = false,
  Function()? onTap,
  Function(String)? onSearch,
}) {
  return SizedBox(
    height: 36,
    child: TextField(
      controller: controller,
      focusNode: focusNode,
      decoration: InputDecoration(
          hintText: hintText,
          suffixIcon: IconButton(
            onPressed: () {
              onSearch?.call(controller?.text ?? '');
            },
            icon: const Icon(
              Icons.search,
              color: Color(0xFFA9A9A9),
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: const Color(0xFFF5F5F5),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16)),
      textInputAction: TextInputAction.search,
      readOnly: readOnly,
      onSubmitted: onSearch,
      onTap: onTap,
    ),
  );
}
