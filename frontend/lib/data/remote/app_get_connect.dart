import 'package:alumni_developer/data/repository/jwt_repository.dart';
import 'package:alumni_developer/support/safe_request.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../presentation/intro/login/email/login_email_page.dart';

class AppGetConnect extends GetConnect {
  AppGetConnect() {
    httpClient.baseUrl = 'http://43.201.161.114';
    httpClient.addRequestModifier<dynamic>((request) async {
      request.headers['Authorization'] = (await JWTRepository().getAccessToken()) ?? '';
      return request;
    });

    httpClient.addResponseModifier((request, response) async {
      if (response.statusCode == 401) {
        if (response.bodyString?.contains('JWT_NOT_VALID') == true) {
          debugPrint('------------------ JWT BEGIN ------------------');
          debugPrint('JWT - TRY TO REISSUE JWT');
          try {
            final accessToken = await JWTRepository().autoReissue();

            if (accessToken != null) {
              debugPrint('JWT - REISSUE SUCCESS');
              JWTRepository().setAccessToken(accessToken);
              throw SafeResult.jwtReissued;
            } else {
              debugPrint('JWT - REISSUE FAILURE');
            }
          } catch (error) {
            switch (error) {
              case JWTError.jwtNotExist:
              case JWTError.jwtAccessNotValid:
              case JWTError.jwtExpired:
                debugPrint('JWT - JWT NOT EXIST OR NOT VALID');
                Get.offAll(() => LoginEmailPage());
                break;
              case JWTError.serverError:
                debugPrint('JWT - SERVER ERROR');
                break;
              case SafeResult.jwtReissued:
                debugPrint('JWT - JWT REISSUED');
                throw SafeResult.jwtReissued;
              default:
                debugPrint('JWT - UNKNOWN ERROR: $error');
                break;
            }
          }
          debugPrint('------------------ JWT END ------------------');
        }
      }
      return response;
    });
  }
}
