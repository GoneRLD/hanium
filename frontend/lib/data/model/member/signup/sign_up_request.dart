class SignUpRequest {
  SignUpRequest({
    required this.email,
    required this.agreement1,
    required this.agreement2,
    required this.classOf,
    required this.major,
    required this.nickname,
    required this.fcmToken,
  });

  String email;
  bool agreement1;
  bool agreement2;
  String classOf;
  String major;
  String nickname;
  String fcmToken;

  SignUpRequest.fromJson(Map<String, dynamic> json)
      : email = json['email'],
        agreement1 = json['agreement1'],
        agreement2 = json['agreement2'],
        classOf = json['classOf'],
        major = json['major'],
        nickname = json['nickname'],
        fcmToken = json['fcmToken'];

  Map<String, dynamic> toJson() =>
      {
        'email': email,
        'agreement1': agreement1,
        'agreement2': agreement2,
        'classOf': classOf,
        'major': major,
        'nickname': nickname,
        'fcmToken': fcmToken,
      };
}
