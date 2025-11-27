import 'package:alumni_developer/presentation/home/board/view/view_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'dart:convert';

//top level function으로 선언해야함
Future<void> handleBackgroundMessage(RemoteMessage? message) async {
  //50개가 될 때까지 계속 추가, 50개가 넘어가면 제일 오래된 알림 지우고 넣기 그럼
  if (NotificationController.to.notificationHistory.length < 50) {
    NotificationController.to.notificationHistory.removeAt(0);
    NotificationController.to.notificationHistory
        .add(message!.notification!.body!);
  } else {
    NotificationController.to.notificationHistory
        .add(message!.notification!.body!);
  }
}

class NotificationController extends GetxController {
  static NotificationController get to => Get.find(); //어디서든 호출 가능
  FirebaseMessaging _messaging = FirebaseMessaging.instance;
  String? fcmToken = '';
  var notificationHistory = <String>[];
  final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  //안드로이드 채널 설정
  final channel = const AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // name
    description:
    'This channel is used for important notifications.', // description
    importance: Importance.max,
  );

  //onselected
  void handleMessage(RemoteMessage? remoteMessage) {
    //이런식으로 작성
    switch (remoteMessage!.data['type']) {
      case "post":
        Get.to(() => ViewPage());
    }
  }

  @override
  void onInit() {
    _init();
    super.onInit();
  }

  Future<void> _init() async {
    await Firebase.initializeApp();
    //권한요청, android 13부터 필수
    await _messaging.requestPermission(
      badge: true,
      alert: true,
      sound: true,
    );
    //토큰 받기
    try {
      fcmToken = await _messaging.getToken();
    } catch (e) {
      //TODO 예외처리하기
    }
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
    initPush();
  }

  Future initPush() async {
    AndroidInitializationSettings androidInitializationSettings =
    const AndroidInitializationSettings('defaultIcon');
    InitializationSettings initializationSettings =
    InitializationSettings(android: androidInitializationSettings);

    await flutterLocalNotificationsPlugin.initialize(
        initializationSettings,
        onDidReceiveNotificationResponse: (NotificationResponse res) {
          if (res.payload != null) {
            final payload = jsonDecode(res.payload!);
            switch (payload['type']) {
              case "팔로우":
              //팔로우 페이지로 가
                break;
              case "게시글":
              //상세보기로 가
                Get.to(() => ViewPage(), arguments: {'postId': payload['postId']});
                break;
            }
          }
        });
    //terminated 상태에서 앱이 오픈되었을 때,
    FirebaseMessaging.instance.getInitialMessage().then(handleMessage);

    //백그라운드 수신
    FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);

    //백그라운드 상태에서 앱이 오픈되었을 때
    FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);

    //포그라운드 수신
    FirebaseMessaging.onMessage.listen((RemoteMessage? message) {
      if (message != null) {
        flutterLocalNotificationsPlugin.show(
            0,
            message.notification!.title,
            message.notification!.body,
            NotificationDetails(
              android: AndroidNotificationDetails(
                channel.id,
                channel.name,
                channelDescription: channel.description,
                //TODO 아이콘 뭐하지, 이게 앱바에 보일 아이콘
                icon: '',
                //TODO 이게 notification 내부에 보이는 아이콘
                largeIcon: DrawableResourceAndroidBitmap(''),
              ),
              //TODO iosDetails 설정
            ),
            payload: jsonEncode(message.data)); //한번에 다 받기
        //포그라운드 상태에서 알림이 와도 history 리스트에는 저장
        notificationHistory.add(message.notification!.body!);
      }
    });
  }
}