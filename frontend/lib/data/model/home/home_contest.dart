class HomeContest {
  HomeContest({
    required this.contestId,
    required this.title,
    required this.period,
    required this.poster,
  });

  final int contestId;
  final String title, period, poster;

  factory HomeContest.fromJson(Map<String, dynamic> json) => HomeContest(
        contestId: json["contestId"],
        title: json["title"],
        period: json["period"],
        poster: json["poster"],
      );

  Map<String, dynamic> toJson() => {
        "contestId": contestId,
        "title": title,
        "period": period,
        "poster": poster,
      };
}
