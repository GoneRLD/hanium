import 'dart:ffi';

class TeamApproveRequest {
  TeamApproveRequest({
    required this.memberList,
  });

  final List<Long> memberList;

  factory TeamApproveRequest.fromJson(Map<String, dynamic> json) {
    return TeamApproveRequest(
      memberList: json['memberList'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'memberList': memberList,
    };
  }
}
