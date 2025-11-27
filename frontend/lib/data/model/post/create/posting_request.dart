class PostingRequest {
  int boardId;
  String title;
  String content;
  List<String> hashTag;
  bool isEnabledGPT;

  PostingRequest(
      {required this.boardId,
      required this.title,
      required this.content,
      required this.hashTag,
      required this.isEnabledGPT});

  PostingRequest.fromJson(Map<String, dynamic> json)
      : boardId = json['boardId'],
        title = json['title'],
        content = json['content'],
        hashTag = List<String>.from(json['hashTag']),
        isEnabledGPT = json['isEnabledGPT'];

  Map<String, Object?> toJson() {
    return {
      'boardId': boardId,
      'title': title,
      'content': content,
      'hashTag': hashTag,
      'isEnabledGPT': isEnabledGPT
    };
  }
}
