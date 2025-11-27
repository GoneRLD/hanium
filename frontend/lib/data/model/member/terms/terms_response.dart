import 'package:alumni_developer/data/model/base_response.dart';

import 'terms.dart';

class TermsResponse extends BaseResponse {
  TermsResponse(int code, String message, {required this.data})
      : super(code: code, message: message);

  List<Terms> data;

  TermsResponse.fromJson(Map<String, dynamic> json)
      : data = List<Terms>.from(
            json['data'].map((data) => Terms.fromJson(data)).toList()),
        super.fromJson(json);

  @override
  Map<String, dynamic> toJson() => {
        'code': code,
        'message': message,
        'data': data,
      };
}
