import 'package:alumni_developer/data/model/contest/detail/contest_detail_response.dart';
import 'package:alumni_developer/data/repository/contest_repository.dart';
import 'package:alumni_developer/support/safe_request.dart';
import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart' as RxDart;

import '../../board/board_controller.dart';

class ContestDetailController extends GetxController {
  late final int contestId;

  final _refreshEvent = RxDart.PublishSubject<void>();
  late final contestDetailResponse = Rx<ContestDetailResponse?>(null)
    ..bindStream(_refreshEvent.transform(RxDart.SwitchMapStreamTransformer(
      (event) => safeRequest(() => ContestRepository().fetchDetail(contestId))
          .asStream(),
    )));

  // late final contestDetailResponse = Rx<ContestDetailResponse?>(null)
  //   ..bindStream(safeRequest(() => ContestRepository().fetchDetail(contestId))
  //       .asStream());

  late final likes = Rx<int>(0)
    ..bindStream(contestDetailResponse.map((res) => res?.data.likes ?? 0));

  final a = 1.obs;
  late final isLike = Rx<bool>(false)
    ..bindStream(contestDetailResponse.map((res) => res?.data.isLike ?? false));

  @override
  void onInit() {
    super.onInit();
    _init();
  }

  void _init() {
    if (Get.arguments != null && Get.arguments['contestId'] != null) {
      contestId = Get.arguments['contestId'];
    } else {
      Future.delayed(Duration.zero, () => Get.back());
    }

    Future.delayed(Duration.zero, fetch);
  }

  void changeFavorite() async {
    await safeRequest(() => ContestRepository().like(contestId));
    fetch();

    Get.find<BoardController>().fetchAndUpdateArticles();
  }

  void fetch() {
    _refreshEvent.add(null);
  }
}

class TempContestTeamInfo {
  TempContestTeamInfo({
    required this.id,
    required this.name,
    required this.profilePath,
    required this.content,
    required this.date,
    required this.areas,
    required this.members,
  });

  int id;
  String name, profilePath, content, date;
  List<String> areas;
  (int, int) members;
}
