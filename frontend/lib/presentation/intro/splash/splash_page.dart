import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'splash_controller.dart';

class SplashPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SplashController());

    return Scaffold(
      body: Center(
        child: Text('Splash'),
      ),
    );
  }
}
