import 'package:alumni_developer/data/model/home/profile.dart';

import 'home_article.dart';

class Home {
  Home(this.profile, this.popularPosts);

  final Profile profile;
  final List<HomeArticle> popularPosts;

  factory Home.fromJson(Map<String, dynamic> json) => Home(
      Profile.fromJson(json['profile']),
      List<HomeArticle>.from(
          json['popularPosts'].map((data) => HomeArticle.fromJson(data)).toList()));
}
