import 'package:alumni_developer/data/model/post/writer.dart';

class Recomment {
  Recomment({
    required this.id,
    required this.likes,
    required this.content,
    required this.writer,
  });

  final int id;
  final int likes;
  final String content;
  final Writer writer;

  factory Recomment.fromJson(Map<String, dynamic> json) => Recomment(
        id: json["id"],
        likes: json["likes"],
        content: json["content"],
        writer: Writer.fromJson(json["writer"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "likes": likes,
        "content": content,
        "writer": writer.toJson(),
      };
}
