import 'package:alumni_developer/data/remote/app_get_connect.dart';

import '../model/base_response.dart';

class ProfileRepository extends AppGetConnect {
  Future<BaseResponse> patchNickname(
    int memberId,
    String nickname,
  ) async {
    final response = await patch(
      '/profile/edit/nickname/${memberId}',
      {
        'nickname': nickname,
      },
    );

    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> patchIntroduction(
    int memberId,
    String introduction,
  ) async {
    final response = await patch(
      '/profile/edit/introduction/$memberId',
      {
        'introduction': introduction,
      },
    );

    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> patchInstagram(
    int memberId,
    String link,
  ) async {
    final response = await patch(
      '/profile/edit/instagram/$memberId',
      {
        'link': link,
      },
    );

    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> patchGithub(
    int memberId,
    String link,
  ) async {
    final response = await patch(
      '/profile/edit/github/$memberId',
      {
        'link': link,
      },
    );

    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> patchFacebook(
    int memberId,
    String link,
  ) async {
    final response = await patch(
      '/profile/edit/facebook/$memberId',
      {
        'link': link,
      },
    );

    return BaseResponse.fromJson(response.body);
  }
}
