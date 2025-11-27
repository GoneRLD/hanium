import 'package:alumni_developer/data/remote/app_get_connect.dart';

import '../post/tag/tag_response.dart';

class TagRepository extends AppGetConnect {
  Future<TagResponse> all() async {
    final response = await get('/tag/all');
    return TagResponse.fromJson(response.body);
  }
}