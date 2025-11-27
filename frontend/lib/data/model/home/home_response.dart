import 'package:alumni_developer/data/model/base_response.dart';

import 'home_article.dart';
import 'home_contest.dart';
import 'profile.dart';

class HomeResponse extends BaseResponse {
  HomeResponse(
    int code,
    String message, {
    required this.profile,
    required this.contest,
    required this.popularPost,
  }) : super(code: code, message: message);

  Profile profile;
  List<HomeContest> contest;
  List<HomeArticle> popularPost;

  HomeResponse.fromJson(Map<String, dynamic> json)
      : profile = Profile.fromJson(json['profile']),
        contest = List<HomeContest>.from(
            json['contest'].map((x) => HomeContest.fromJson(x))),
        popularPost = List<HomeArticle>.from(
            json['popularPost'].map((x) => HomeArticle.fromJson(x))),
        super.fromJson(json);

  @override
  Map<String, dynamic> toJson() => {
        'code': code,
        'message': message,
        'profile': profile.toJson(),
        'contest': List<dynamic>.from(contest.map((x) => x.toJson())),
        'popularPost': List<dynamic>.from(popularPost.map((x) => x.toJson())),
      };
}
