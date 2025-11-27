class TeamCreateRequest {
  TeamCreateRequest({
    required this.contestId,
    required this.title,
    required this.region,
    required this.total,
    required this.content,
  });

  final int contestId;
  final String title;
  final String region;
  final int total;
  final String content;

  factory TeamCreateRequest.fromJson(Map<String, dynamic> json) {
    return TeamCreateRequest(
      contestId: json['contestId'],
      title: json['title'],
      region: json['region'],
      total: json['total'],
      content: json['content'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'contestId': contestId,
      'title': title,
      'region': region,
      'total': total,
      'content': content,
    };
  }
}
