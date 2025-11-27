import 'package:alumni_developer/data/model/post/comment.dart';
import 'package:alumni_developer/data/model/post/comment_list.dart';

import 'writer.dart';

class Article {
  Article(
      {required this.boardId,
      required this.postId,
      required this.title,
      required this.content,
      required this.createTime,
      this.hashTag,
      required this.likes,
      required this.comments,
      required this.writer,
      this.commentList});

  final int boardId, postId;
  final String title, content, createTime;
  final List<String>? hashTag;
  final int likes;
  final int comments;
  final Writer writer;
  final List<Comment>? commentList;

  factory Article.fromJson(Map<String, dynamic> json) => Article(
        boardId: json["boardId"],
        postId: json["postId"],
        title: json["title"],
        content: json["content"],
        createTime: json["createTime"],
        hashTag: json["hashTag"] == null
            ? null
            : List<String>.from(json["hashTag"].map((x) => x)),
        likes: json['likes'],
        comments: json['comments'],
        writer: Writer.fromJson(json["writer"]),
        commentList: json['commentList'] == null
            ? null
            : List<Comment>.from(
                json['commentList'].map((x) => Comment.fromJson(x)),
              ),
      );

  Map<String, dynamic> toJson() => {
        "boardId": boardId,
        "postId": postId,
        "title": title,
        "content": content,
        "createTime": createTime,
        "hashTag": hashTag,
        "writer": writer.toJson(),
        "commentList": commentList
      };
}
