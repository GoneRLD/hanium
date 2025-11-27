import 'package:alumni_developer/data/model/post/comment.dart';

class CommentList {
  final List<Comment> commentList;

  CommentList({required this.commentList});

  CommentList.fromJson(Map<String, dynamic> json)
      : commentList = List<Comment>.from(
            json['commentList'].map((x) => Comment.fromJson(x)));

  Map<String, dynamic> toJson() =>
      {"commentList": commentList.map((comment) => comment.toJson()).toList()};
}
