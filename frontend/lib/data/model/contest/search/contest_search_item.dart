

class ContestSearchItem {
  ContestSearchItem({
    required this.contestId,
    required this.title,
    required this.content,
    required this.field,
    required this.poster,
    required this.likes,
    required this.teams,
  });

  final int contestId;

  final String title, content;
  final String field, poster;

  final int likes, teams;

  factory ContestSearchItem.fromJson(Map<String, dynamic> json) {
    return ContestSearchItem(
      contestId: json['contestId'],
      title: json['title'],
      content: json['content'],
      field: json['field'],
      poster: json['poster'],
      likes: json['likes'],
      teams: json['teams'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'contestId': contestId,
      'title': title,
      'content': content,
      'field': field,
      'poster': poster,
      'likes': likes,
      'teams': teams,
    };
  }
}
