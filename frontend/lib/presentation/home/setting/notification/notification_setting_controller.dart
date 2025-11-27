import 'package:get/get.dart';

class NotificationSettingController extends GetxController {
  final _isGeneralNotification = true.obs;
  bool get isGeneralNotification => _isGeneralNotification.value;
  set isGeneralNotification(bool value) => _isGeneralNotification.value = value;

  final _isUserNotification = true.obs;
  bool get isUserNotification => _isUserNotification.value;
  set isUserNotification(bool value) => _isUserNotification.value = value;

  void changeGeneralNotification(bool value) {
    isGeneralNotification = value;
  }

  void changeUserNotification(bool value) {
    isUserNotification = value;
  }
}