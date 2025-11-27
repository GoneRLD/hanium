import 'package:alumni_developer/data/model/base_response.dart';

import '../article.dart';

class ViewResponse extends BaseResponse {
  ViewResponse(int code, String message, this.count, this.data)
      : super(code: code, message: message);

  final int count;
  final Article data;

  ViewResponse.fromJson(Map<String, dynamic> json)
      : count = json['count'],
        data = Article.fromJson(json['data']),
        super.fromJson(json);
}
