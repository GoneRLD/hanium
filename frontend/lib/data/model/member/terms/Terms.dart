class Terms {
  Terms({required this.id, required this.title, required this.content});

  int id;
  String title, content;

  Terms.fromJson(Map<String, dynamic> json)
      : id = json['id'],
        title = json['title'],
        content = json['content'];

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'content': content,
      };
}
