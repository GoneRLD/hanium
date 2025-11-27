import 'package:alumni_developer/data/model/team/create/team_create_request.dart';
import 'package:alumni_developer/data/repository/team_repository.dart';
import 'package:alumni_developer/presentation/home/board/board_controller.dart';
import 'package:alumni_developer/presentation/home/contest/detail/contest_detail_controller.dart';
import 'package:alumni_developer/support/safe_request.dart';
import 'package:get/get.dart';

// TODO 수정 모드는 기존 게시글 수정과 비슷하게 하시면 되실 것 같습니다.
class ContestCreateTeamController extends GetxController {
  var contestId = 0;

  final title = ''.obs;
  final region = ''.obs;
  final total = 1.obs;
  final content = ''.obs;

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
  }

  void changeTitle(String value) => title.value = value;

  void changeArea(String value) => region.value = value;

  void changeCount(int value) => total.value = value;

  void changeContent(String value) => content.value = value;

  void createTeam() async {
    if (title.value.isEmpty) {
      _showSnackBar('제목을 입력해 주세요: ${title.value}');
    } else if (region.value.isEmpty) {
      _showSnackBar('활동 지역을 입력해 주세요');
    } else if (content.value.isEmpty) {
      _showSnackBar('내용을 입력해 주세요');
    } else {
      final response = await safeRequest(
        () => TeamRepository().createTeam(
          contestId,
          TeamCreateRequest(
            contestId: contestId,
            title: title.value,
            region: region.value,
            total: total.value,
            content: content.value,
          ),
        ),
      );

      if (response?.code == 200) {
        try {
          Get.find<ContestDetailController>().refresh();
          Get.find<BoardController>().fetchAndUpdateArticles();
        } catch (e) {};
        Get.back();
        Get.showSnackbar(
          const GetSnackBar(
            message: '팀을 생성했습니다.',
            duration: Duration(seconds: 2),
          ),
        );
      } else {
        _showSnackBar('팀 생성에 실패했습니다. 다시 시도해 주세요');
      }
    }
  }

  void _showSnackBar(String message) => Get.showSnackbar(
        GetSnackBar(
          message: message,
          duration: const Duration(seconds: 2),
        ),
      );
}
