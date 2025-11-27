import 'package:alumni_developer/data/model/base_response.dart';
import 'package:alumni_developer/data/model/contest/search/contest_search_item.dart';

class ContestSearchResponse extends BaseResponse {
  ContestSearchResponse(int code, String message, {required this.data})
      : super(code: code, message: message);

  final List<ContestSearchItem> data;

  factory ContestSearchResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as List;
    return ContestSearchResponse(
      json['code'],
      json['message'],
      data: List<ContestSearchItem>.from(
        data.map((e) => ContestSearchItem.fromJson(e)),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'message': message,
      'data': data.map((e) => e.toJson()).toList(),
    };
  }
}
