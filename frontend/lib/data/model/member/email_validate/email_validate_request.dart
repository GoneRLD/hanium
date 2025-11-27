class EmailValidateRequest {
  EmailValidateRequest({required this.email});

  String email;

  EmailValidateRequest.fromJson(Map<String, dynamic> json)
      : email = json['email'];

  Map<String, dynamic> toJson() => {'email': email};
}
