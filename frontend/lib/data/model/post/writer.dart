class Writer {
  Writer({
    required this.id,
    required this.nickname,
    this.imagePath,
  });

  final int id;
  final String nickname;
  final String? imagePath;

  factory Writer.fromJson(Map<String, dynamic> json) => Writer(
        id: json["id"],
        nickname: json["nickname"],
        imagePath: json["imagePath"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "nickname": nickname,
        "imagePath": imagePath,
      };
}
