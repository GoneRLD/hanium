import 'contest_team.dart';

class ContestDetail {
  ContestDetail({
    required this.contestId,
    required this.title,
    required this.content,
    required this.period,
    required this.field,
    required this.link,
    required this.poster,
    required this.likes,
    required this.isLike,
    required this.teamList,
  });

  final int contestId;
  final String title, content;
  final String period, field, link, poster;
  final int likes;
  final bool isLike;
  final List<ContestTeam>? teamList;

  factory ContestDetail.fromJson(Map<String, dynamic> json) {
    return ContestDetail(
      contestId: json['contestId'],
      title: json['title'],
      content: json['content'],
      period: json['period'],
      field: json['field'],
      link: json['link'],
      poster: json['poster'],
      likes: json['likes'],
      isLike: json['isLike'],
      teamList: json['teamList'] == null
          ? null
          : List<ContestTeam>.from(
              json['teamList'].map((x) => ContestTeam.fromJson(x)),
            ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'contestId': contestId,
      'title': title,
      'content': content,
      'period': period,
      'field': field,
      'link': link,
      'poster': poster,
      'likes': likes,
      'isLike': isLike,
      'teamList': teamList?.map((e) => e.toJson()).toList(),
    };
  }
}
