import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<T?> safeRequest<T>(Future<T> Function() request) async {
  debugPrint("---------- safeRequest BEGIN ----------");
  try {
    return await request();
  } catch (e) {
    if (e == SafeResult.jwtReissued) {
      debugPrint("JWT REISSUED!");
      return safeRequest(request);
    } else {
      debugPrint("JWT API ERROR: $e");
    }

    Get.showSnackbar(const GetSnackBar(
      message: '오류가 발생하였습니다!',
      duration: Duration(seconds: 2),
    ));
    return null;
  }
}

enum SafeResult {
  success,
  fail,
  jwtReissued
}