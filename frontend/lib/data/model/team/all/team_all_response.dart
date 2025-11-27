import 'package:alumni_developer/data/model/base_response.dart';
import 'package:alumni_developer/data/model/team/all/member.dart';

class TeamAllResponse extends BaseResponse {
  TeamAllResponse(
    int code,
    String message, {
    required this.teamLeaderId,
    required this.isClosed,
    required this.total,
    required this.current,
    required this.count,
    required this.data,
  }) : super(code: code, message: message);
  final int teamLeaderId;
  final bool isClosed;
  final int total, current, count;
  final List<Member> data;

  factory TeamAllResponse.fromJson(Map<String, dynamic> json) {
    return TeamAllResponse(
      json['code'],
      json['message'],
      teamLeaderId: json['teamLeaderId'],
      isClosed: json['isClosed'],
      total: json['total'],
      current: json['current'],
      count: json['count'],
      data: List<Member>.from(json['data'].map((x) => Member.fromJson(x))),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'message': message,
      'total': total,
      'current': current,
      'count': count,
      'data': data.map((e) => e.toJson()).toList(),
    };
  }
}
