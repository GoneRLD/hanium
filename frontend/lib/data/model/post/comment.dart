import 'package:alumni_developer/data/model/post/recomment.dart';
import 'package:alumni_developer/data/model/post/writer.dart';

class Comment {
  Comment(
      {required this.id,
      required this.likes,
      required this.content,
      required this.writer,
      this.recommentList});

  final int id;
  final int likes;
  final String content;
  final Writer writer;
  final List<Recomment>? recommentList;

  factory Comment.fromJson(Map<String, dynamic> json) => Comment(
      id: json["id"],
      likes: json["likes"],
      content: json["content"],
      writer: Writer.fromJson(json["writer"]),
      recommentList: json['recommentList'] == null
          ? null
          : List<Recomment>.from(
              json['recommentList'].map((x) => Recomment.fromJson(x))));

  Map<String, dynamic> toJson() => {
        "id": id,
        "likes": likes,
        "content": content,
        "writer": writer.toJson(),
        "recommentList": recommentList
      };
}
