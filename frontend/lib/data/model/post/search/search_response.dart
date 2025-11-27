import 'package:alumni_developer/data/model/base_response.dart';
import 'package:alumni_developer/data/model/post/article.dart';

class SearchResponse extends BaseResponse {
  SearchResponse(int code, String message,
      {required this.count, this.tagRank, this.data})
      : super(code: code, message: message);

  int count;
  List<String>? tagRank;
  List<Article>? data;

  SearchResponse.fromJson(Map<String, dynamic> json)
      : count = json['count'],
        tagRank = List<String>.from(json['tagRank'] ?? []),
        data = List<Article>.from(
            json['data'].map((data) => Article.fromJson(data))),
        super.fromJson(json);
}
