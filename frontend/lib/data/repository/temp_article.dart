import '../model/post/comment_list.dart';
import '../model/post/writer.dart';

class TempArticle {
  TempArticle(
      {
        required this.boardId,
        required this.postId,
        required this.title,
        required this.content,
        required this.createTime,
        this.hashTag,
        required this.likes,
        required this.comments,
        required this.writer,
        this.commentList
      });

  final int boardId, postId;
  final String title, content, createTime;
  final List<String>? hashTag;
  final int likes;
  final int comments;
  final Writer writer;
  final List<CommentList>? commentList;

  factory TempArticle.fromJson(Map<String, dynamic> json) => TempArticle(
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
        : List<CommentList>.from(
      json['commentList'].map((x) => CommentList.fromJson(x)),
    ),
  );

  // Map<String, dynamic> toJson() => {
  //   "boardId": boardId,
  //   "postId": postId,
  //   "title": title,
  //   "content": content,
  //   "createTime": createTime,
  //   "hashTag": hashTag,
  //   "writer": writer.toJson(),
  //   "commentList": commentList
  // };
}
