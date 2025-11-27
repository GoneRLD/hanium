import 'package:alumni_developer/data/repository/home_repository.dart';
import 'package:alumni_developer/data/repository/member_repository.dart';
import 'package:alumni_developer/log_helper.dart';
import 'package:alumni_developer/support/safe_request.dart';
import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart' as RxDart;

import '../../data/model/home/home_article.dart';
import '../../data/model/home/home_contest.dart';
import '../../data/model/home/profile.dart';

class HomeController extends GetxController {
  final _refreshEvent = RxDart.PublishSubject<void>();

  late final _homeResponse =
      _refreshEvent.transform(RxDart.SwitchMapStreamTransformer(
    (event) => safeRequest(() => HomeRepository().fetch()).asStream(),
  ));

  late final profile = Rx<Profile?>(null)
    ..bindStream(_homeResponse.map((res) => res?.profile));

  late final contests = Rx<List<HomeContest>?>(null)
    ..bindStream(_homeResponse.map((res) => res?.contest));

  late final popularPosts = Rx<List<HomeArticle>?>(null)
    ..bindStream(_homeResponse.map((res) => res?.popularPost));

  void fetch() {
    _refreshEvent.add(());
    // refreshEvent.value++;
  }

  @override
  void onInit() {
    super.onInit();
    Future.delayed(Duration.zero, () => fetch());

    profile.listen((profile) async {
      if(profile != null) {
        LogHelper.print("SET PROFILE");
        MemberRepository().setProfile(profile);

        final t = await MemberRepository().getProfile();
        LogHelper.print("GET PROFILE: ${t?.toJson()}");
      }
    });
  }
}
