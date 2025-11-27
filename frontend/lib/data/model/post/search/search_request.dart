class SearchRequest {
  int id;
  String? hashTag;
  String content;

  SearchRequest({
    required this.id,
    this.hashTag,
    required this.content,
  });

  factory SearchRequest.fromJson(Map<String, dynamic> json) => SearchRequest(
        id: json["id"],
        hashTag: json["hashTag"],
        content: json["content"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "hashTag": hashTag,
        "content": content,
      };
}
