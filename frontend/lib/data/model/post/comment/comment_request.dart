class CommentRequest {
  String content;

  CommentRequest({
    required this.content,
  });

  CommentRequest.fromJson(Map<String, dynamic> json)
      : content = json['content'];

  Map<String, Object?> toJson() {
    return {
      'content': content,
    };
  }
}
