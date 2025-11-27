import 'package:alumni_developer/data/model/member/inquiry/inquiry_request.dart';
import 'package:alumni_developer/data/model/member/terms/terms_response.dart';
import 'package:alumni_developer/data/remote/app_get_connect.dart';
import 'package:flutter/rendering.dart';
import 'package:hive_flutter/adapters.dart';

import '../model/base_response.dart';
import '../model/home/profile.dart';
import '../model/member/email_validate/email_validate_request.dart';
import '../model/member/interest_field/InterestFieldRequest.dart';
import '../model/member/profile_image/profile_image_request.dart';
import '../model/member/signup/sign_up_request.dart';
import 'jwt_repository.dart';

class MemberRepository extends AppGetConnect {
  Future<BaseResponse> postSignUp(SignUpRequest request) async {
    final response = await post('/member/sign-up', request.toJson());

    // 사실 여기서 하면 안되지만... 일단...
    final tokens = (response.headers?['authorization'], response.headers?['authorization-refresh']);
    if (tokens.$1 != null && tokens.$2 != null) {
      JWTRepository().setTokens(tokens.$1!, tokens.$2!);
    }

    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> postProfileImage(ProfileImageRequest request) async {
    final response = await post('/member/profile-image',request.toJson());
    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> putInterestField(InterestFieldRequest request) async {
    final response = await post('/member/interest-field',request.toJson());
    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> postEmailValidate(EmailValidateRequest request) async {
    final response = await post('/member/email-validate', request.toJson());
    return BaseResponse.fromJson(response.body);
  }

  Future<TermsResponse> getTerms() async {
    final response = await get('/member/terms');
    return TermsResponse.fromJson(response.body);
  }

  Future<BaseResponse> postInquiry(InquiryRequest request) async {
    final response = await post('/member/inquiry', request.toJson());
    return BaseResponse.fromJson(response.body);
  }

  Future clearProfile() async {
    await Hive.openBox('profile');
    Hive.box('profile').put('profile', null);
  }

  Future setProfile(Profile profile) async {
    await Hive.openBox('profile');
    Hive.box('profile').put('profile', profile);
  }

  Future<Profile> getProfile() async {
    await Hive.openBox('profile');
    return Hive.box('profile').get('profile');
  }

  Future<BaseResponse> postLogout() async {
    final response = await post('/logout', null);
    return BaseResponse.fromJson(response.body);
  }
}
