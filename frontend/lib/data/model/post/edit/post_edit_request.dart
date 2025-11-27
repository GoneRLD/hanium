class PostEditRequest {
  String title;
  String content;
  List<String> hashtags;

  PostEditRequest(
      {required this.title, required this.content, required this.hashtags});

  PostEditRequest.fromJson(Map<String, dynamic> json)
      : title = json['title'],
        content = json['content'],
        hashtags = List<String>.from(json['hashtags']);

  Map<String, Object?> toJson() {
    return {
      'title': title,
      'content': content,
      'hashtags': hashtags,
    };
  }
}
