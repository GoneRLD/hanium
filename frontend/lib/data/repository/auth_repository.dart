import 'package:alumni_developer/data/model/login/login_request.dart';
import 'package:alumni_developer/data/remote/app_get_connect.dart';

import '../model/base_response.dart';
import 'jwt_repository.dart';

class AuthRepository extends AppGetConnect {
  Future<BaseResponse> postLogin(LoginRequest request) async {
    final response = await post('/login', request.toJson());
    // 사실 여기서 하면 안되지만... 일단...
    final tokens = (response.headers?['authorization'], response.headers?['authorization-refresh']);
    if (tokens.$1 != null && tokens.$2 != null) {
      JWTRepository().setTokens(tokens.$1!, tokens.$2!);
    }

    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> postReissue(Reissue) async {
    final response = await post('https://haeyum.dev/hanium/reissue', request);
    throw UnimplementedError(); // 백엔드 논의 필요
  }
}
