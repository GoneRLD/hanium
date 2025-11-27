import 'package:alumni_developer/data/repository/jwt_repository.dart';
import 'package:alumni_developer/log_helper.dart';
import 'package:alumni_developer/presentation/home/board/board_page.dart';
import 'package:alumni_developer/presentation/home/contest/detail/contest_detail_page.dart';
import 'package:alumni_developer/presentation/home/contest/join/contest_team_page.dart';
import 'package:alumni_developer/presentation/home/main_page.dart';
import 'package:alumni_developer/presentation/intro/login/email/login_email_page.dart';
import 'package:get/get.dart';

import '../../home/home_page.dart';
import 'splash_state.dart';

class SplashController extends GetxController {
  final _splashState = SplashState.initial.obs;
  SplashState get splashState => _splashState.value;

  @override
  void onReady() {
    super.onReady();
    _init();
  }

  Future<void> _init() async {
    _splashState.value = SplashState.loading;
    await Future.delayed(const Duration(milliseconds: 500));
    _splashState.value = SplashState.loaded;

    LogHelper.print("ACCESS-TOKEN: ${await JWTRepository().getAccessToken()}");
    LogHelper.print("REFRESH-TOKEN: ${await JWTRepository().getRefreshToken()}");

    if ((await JWTRepository().getRefreshToken())?.isNotEmpty == true) {
      Get.offAll(() => MainPage());
      // Get.off(() => ContestTeamPage());
    } else {
      Get.offAll(() => LoginEmailPage());
    }
  }
}