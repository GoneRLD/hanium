import 'package:alumni_developer/data/model/base_response.dart';
import 'package:alumni_developer/data/model/post/tag/tag.dart';

class TagResponse extends BaseResponse {
  TagResponse({
    required int code,
    required String message,
    required this.count,
    required this.data,
  }) : super(code: code, message: message);

  int count;
  List<Tag> data;

  factory TagResponse.fromJson(Map<String, dynamic> json) => TagResponse(
        code: json["code"],
        message: json["message"],
        count: json["count"],
        data: List<Tag>.from(json["data"].map((x) => Tag.fromJson(x))),
      );
}
