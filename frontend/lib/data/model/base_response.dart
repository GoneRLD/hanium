class BaseResponse {
  BaseResponse({required this.code, required this.message});

  int code;
  String message;

  BaseResponse.fromJson(Map<String, dynamic> json)
      : code = json['code'],
        message = json['message'];

  Map<String, dynamic> toJson() => {'code': code, 'message': message};
}
