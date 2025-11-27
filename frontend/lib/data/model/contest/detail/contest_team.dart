import 'package:alumni_developer/data/model/post/writer.dart';

class ContestTeam {
  ContestTeam({
    required this.id,
    required this.title,
    required this.createTime,
    required this.region,
    required this.total,
    required this.current,
    required this.writer,
  });

  final int id;

  final String title, createTime, region;
  final int total, current;

  final Writer writer;

  factory ContestTeam.fromJson(Map<String, dynamic> json) {
    return ContestTeam(
      id: json['id'],
      title: json['title'],
      createTime: json['createTime'],
      region: json['region'],
      total: json['total'],
      current: json['current'],
      writer: Writer.fromJson(json['writer']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'createTime': createTime,
      'region': region,
      'total': total,
      'current': current,
      'writer': writer.toJson(),
    };
  }
}
