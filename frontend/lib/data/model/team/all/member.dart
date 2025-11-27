class Member {
  Member({
    required this.id,
    required this.univ,
    required this.major,
    required this.interest,
    required this.approve,
    required this.nickname,
    required this.imagePath,
  });

  final int id;
  final String univ;
  final String major;
  final List<String> interest;
  final bool approve;
  final String nickname;
  final String? imagePath;

  factory Member.fromJson(Map<String, dynamic> json) {
    return Member(
      id: json['id'],
      univ: json['univ'],
      major: json['major'],
      interest: List<String>.from(json['interest'].map((x) => x)),
      approve: json['approve'],
      nickname: json['nickname'],
      imagePath: json['imagePath'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'univ': univ,
      'major': major,
      'interest': interest,
      'approve': approve,
      'nickname': nickname,
      'imagePath': imagePath,
    };
  }
}
