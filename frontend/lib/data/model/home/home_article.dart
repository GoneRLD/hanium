import 'package:alumni_developer/data/model/post/comment_list.dart';

import '../post/writer.dart';

class HomeArticle {
  HomeArticle(
      {required this.boardId,
      required this.postId,
      required this.title,
      required this.content,
      required this.createTime,
      this.hashTag,
      required this.writer});

  final int boardId, postId;
  final String title, content, createTime;
  final List<String>? hashTag;
  final Writer writer;

  factory HomeArticle.fromJson(Map<String, dynamic> json) => HomeArticle(
        boardId: json["boardId"],
        postId: json["postId"],
        title: json["title"],
        content: json["content"],
        createTime: json["createTime"],
        hashTag: json["hashTag"] == null
            ? null
            : List<String>.from(json["hashTag"].map((x) => x)),
        writer: Writer.fromJson(json["writer"]),
      );

  Map<String, dynamic> toJson() => {
        "boardId": boardId,
        "postId": postId,
        "title": title,
        "content": content,
        "createTime": createTime,
        "hashTag": hashTag,
        "writer": writer.toJson()
      };
}
