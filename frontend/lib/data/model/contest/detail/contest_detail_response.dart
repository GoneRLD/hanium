import 'package:alumni_developer/data/model/base_response.dart';
import 'package:alumni_developer/data/model/contest/detail/contest_detail.dart';

class ContestDetailResponse extends BaseResponse {
  ContestDetailResponse(
    int code,
    String message, {
    required this.count,
    required this.data,
  }) : super(code: code, message: message);

  final int count;
  final ContestDetail data;

  factory ContestDetailResponse.fromJson(Map<String, dynamic> json) {
    return ContestDetailResponse(
      json['code'],
      json['message'],
      count: json['count'],
      data: ContestDetail.fromJson(json['data']),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'message': message,
      'count': count,
      'data': data.toJson(),
    };
  }
}
