import 'package:hive/hive.dart';

part 'profile.g.dart';

@HiveType(typeId: 1)
class Profile extends HiveObject {
  Profile({
    required this.memberId,
    required this.university,
    required this.major,
    this.profileImage,
  });

  @HiveField(0)
  final int memberId;

  @HiveField(1)
  final String university;

  @HiveField(2)
  final String major;

  @HiveField(3)
  final String? profileImage;

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
        memberId: json['memberId'],
        university: json['university'],
        major: json['major'],
        profileImage: json['profileImage'],
      );

  Map<String, dynamic> toJson() => {
        'memberId': memberId,
        'university': university,
        'major': major,
        'profileImage': profileImage,
      };
}
