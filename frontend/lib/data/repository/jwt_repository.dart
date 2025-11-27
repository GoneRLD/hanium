import 'package:alumni_developer/data/model/base_response.dart';
import 'package:flutter/cupertino.dart';
import 'package:hive/hive.dart';

import '../remote/app_get_connect.dart';

class JWTRepository extends AppGetConnect {
  // Future<(String? accessToken, String? refreshToken)>
  Future<String?> reissue(
      String accessToken, String refreshToken) async {
    final response = await post(
      '/reissue',
      {},
      headers: {
        'Authorization': accessToken,
        'Authorization-refresh': refreshToken
      },
    );

    final baseResponse = BaseResponse.fromJson(response.body);

    switch (baseResponse.code) {
      case 200:
        return response.headers?['authorization'];
      case 400:
        throw JWTError.jwtExpired;
      case 401:
        throw JWTError.jwtAccessNotValid;
      default:
        throw JWTError.serverError;
    }
  }

  Future<String?> autoReissue() async {
    final (accessToken, refreshToken) =
        (await getAccessToken(), await getRefreshToken());

    if (accessToken == null || refreshToken == null) {
      throw Exception(JWTError.jwtNotExist);
    }

    return reissue(accessToken, refreshToken);
  }

  Future<String?> getAccessToken() async {
    await Hive.openBox('jwt');
    return Hive.box('jwt').get('accessToken');
  }

  Future<String?> getRefreshToken() async {
    await Hive.openBox('jwt');
    return Hive.box('jwt').get('refreshToken');
  }

  Future<void> setAccessToken(String accessToken) async {
    await Hive.openBox('jwt');
    Hive.box('jwt').put('accessToken', accessToken);
  }

  Future<void> setRefreshToken(String refreshToken) async {
    await Hive.openBox('jwt');
    Hive.box('jwt').put('refreshToken', refreshToken);
  }

  Future<void> setTokens(String accessToken, String refreshToken) async {
    setAccessToken(accessToken);
    setRefreshToken(refreshToken);
  }

  Future<void> clearTokens() async {
    setAccessToken('');
    setRefreshToken('');
  }
}

enum JWTError { jwtNotExist, jwtAccessNotValid, jwtExpired, serverError }
