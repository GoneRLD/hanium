class LoginRequest {
  LoginRequest(
      {required this.email, required this.certification, this.fcmToken});

  String email;
  String certification;
  String? fcmToken;

  LoginRequest.fromJson(Map<String, dynamic> json)
      : email = json['email'],
        certification = json['certification'],
        fcmToken = json['fcmToken'];

  Map<String, dynamic> toJson() => {
        'email': email,
        'certification': certification,
        'fcmToken': fcmToken,
      };
}
