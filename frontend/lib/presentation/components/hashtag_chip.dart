import 'package:alumni_developer/colors.dart';
import 'package:flutter/material.dart';

Widget hashTagChip(String hashTag, Function(String) onClick) {
  return GestureDetector(
    onTap: () {
      onClick(hashTag);
    },
    child: Chip(
      label: Text(
        '# $hashTag',
        style: const TextStyle(
            color: mainColor,
            fontSize: 12,
            fontWeight: FontWeight.w600),
      ),
      backgroundColor: Colors.white,
      shape: const StadiumBorder(side: BorderSide(color: Color(0xFF979797))),
      visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
    ),
  );
}
