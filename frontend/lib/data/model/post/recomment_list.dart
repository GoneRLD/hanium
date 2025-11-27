import 'package:alumni_developer/data/model/post/recomment.dart';

class RecommentList {
  final List<Recomment> recommentList;

  RecommentList({required this.recommentList});

  RecommentList.fromJson(Map<String, dynamic> json)
      : recommentList = List<Recomment>.from(
            json['recommentList'].map((x) => Recomment.fromJson(x)));

  Map<String, dynamic> toJson() => {
        "recommentList":
            recommentList.map((recomment) => recomment.toJson()).toList()
      };
}
