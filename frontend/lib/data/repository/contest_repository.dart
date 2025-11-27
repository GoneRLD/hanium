import 'package:alumni_developer/data/model/contest/detail/contest_detail_response.dart';
import 'package:alumni_developer/data/model/contest/search/contest_search_response.dart';
import 'package:alumni_developer/data/remote/app_get_connect.dart';

import '../model/base_response.dart';

class ContestRepository extends AppGetConnect {
  static final ContestRepository _contestRepository =
      ContestRepository._internal();

  factory ContestRepository() => _contestRepository;

  ContestRepository._internal();

  Future<ContestSearchResponse> fetchSearch(String content) async {
    final response = await get("/contest/search", query: {
      "query": content,
    });

    return ContestSearchResponse.fromJson(response.body);
  }

  Future<ContestDetailResponse> fetchDetail(int id) async {
    final response = await get("/contest/$id");
    return ContestDetailResponse.fromJson(response.body);
  }

  Future<BaseResponse> like(int contestId) async {
    final response = await post("/contest/like/$contestId", null);
    return BaseResponse.fromJson(response.body);
  }
}
