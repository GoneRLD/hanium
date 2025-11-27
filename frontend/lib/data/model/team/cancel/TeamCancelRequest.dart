import 'dart:ffi';

class TeamCancelRequest {
  TeamCancelRequest({
    required this.memberId,
  });

  Long memberId;

  factory TeamCancelRequest.fromJson(Map<String, dynamic> json) {
    return TeamCancelRequest(
      memberId: json['memberId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'memberId': memberId,
    };
  }
}
