import 'dart:async';

import 'package:alumni_developer/colors.dart';
import 'package:alumni_developer/data/repository/member_repository.dart';
import 'package:alumni_developer/data/repository/team_repository.dart';
import 'package:alumni_developer/log_helper.dart';
import 'package:alumni_developer/presentation/home/board/board_controller.dart';
import 'package:alumni_developer/presentation/home/contest/detail/contest_detail_controller.dart';
import 'package:alumni_developer/support/safe_request.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart' as RxDart;

import '../../../../data/model/team/all/member.dart';

class ContestTeamController extends GetxController {
  final teamId = RxDart.BehaviorSubject<int>();
  final _refreshEvent = RxDart.PublishSubject<void>();

  final profile =
      MemberRepository().getProfile().asStream().asBroadcastStream();

  late final teamAllResponse =
      RxDart.Rx.combineLatest2(teamId, _refreshEvent, (teamId, _) => teamId)
          .flatMap((teamId) => TeamRepository().fetchAll(teamId).asStream())
          .asBroadcastStream();

  late final applicants = Rx<List<(Member, bool)>?>(null)
    ..bindStream(
      teamAllResponse
          .map((res) => res.data.map((e) => (e, e.approve)).toList()),
    );

  // 신청자 목록의 n/n 나타내는 변수
  late final applicantCounts = Rx<(int, int)>((0, 0))
    ..bindStream(teamAllResponse.map((res) => (res.current, res.total)));

  late final isFullMember = Rx<bool>(false)
    ..bindStream(teamAllResponse.map((res) => res.current >= res.total));

  // true면 팀장, false면 팀원
  late final isOwner = Rx<bool>(false)
    ..bindStream(RxDart.Rx.combineLatest2(
        profile.whereNotNull(),
        teamAllResponse,
        (profile, res) => profile.memberId == res.teamLeaderId));

  @override
  void onInit() async {
    super.onInit();
    _init();
  }

  void _init() {
    if (Get.arguments != null && Get.arguments['teamId'] != null) {
      teamId.value = Get.arguments['teamId'] as int;
      Future.delayed(Duration.zero, () => _fetchTeamInfo());
    } else {
      Get.back();
    }
    LogHelper.print(teamId.value);
  }

  // 가입 여부
  late final isAlreadyMember = Rx<bool?>(false)
    ..bindStream(
      RxDart.Rx.combineLatest2(
          profile.whereNotNull(),
          teamAllResponse,
          (profile, res) =>
              res.data.any((element) => element.id == profile.memberId)),
    );

  void _fetchTeamInfo() => _refreshEvent.add(null);

  void _refetch() {
    try {
      _fetchTeamInfo();
      Get.find<ContestDetailController>().fetch();
      Get.find<BoardController?>()?.fetchAndUpdateArticles();
    } catch (_) {}
    ;
  }

  // 우측 상단 버튼 클릭 로직
  void action() {
    if (isOwner.isTrue) {
      registerApprove();
    } else if (isAlreadyMember.value == true) {
      withdrawMember();
    } else if (isAlreadyMember.value == false) {
      registerMember();
    }
  }

  void close() async {
    Get.dialog(
      AlertDialog(
        content: const Text('팀원 모집을 마감하시겠습니까?'),
        actions: [
          TextButton(
              onPressed: () {
                Navigator.pop(Get.overlayContext!);
              },
              child: const Text('취소', style: TextStyle(color: mainColor))),
          TextButton(
            onPressed: () async {
              final response =
                  await safeRequest(() => TeamRepository().close(teamId.value));
              if (response?.code == 200) {
                _refetch();
                Navigator.pop(Get.overlayContext!);
              }
            },
            child: const Text(
              '확인',
              style: TextStyle(color: mainColor),
            ),
          ),
        ],
      ),
    );
  }

  // 팀원 등록하는 로직
  void registerApprove() {
    final approveCount = applicants.value
            ?.where((element) => !element.$1.approve && element.$2)
            .length ??
        0;

    if (approveCount == 0) {
      Get.showSnackbar(
        const GetSnackBar(
          message: '팀원을 선택해주세요.',
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    Get.dialog(
      AlertDialog(
        content: Text('$approveCount명을 팀원으로 등록하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(Get.overlayContext!);
            },
            child: const Text(
              '취소',
              style: TextStyle(color: mainColor),
            ),
          ),
          TextButton(
            onPressed: () {
              final members = applicants.value
                      ?.where((element) => element.$2)
                      .map((e) => e.$1.id)
                      .toList() ??
                  [];

              safeRequest(() => TeamRepository().approve(teamId.value, members))
                  .then(
                (response) {
                  if (response?.code == 200) {
                    _refetch();
                    Navigator.pop(Get.overlayContext!);
                  } else {
                    Navigator.pop(Get.overlayContext!);
                    // Get.showSnackbar(
                    //   GetSnackBar(
                    //     message: response?.message ?? '팀원 등록에 실패했습니다.',
                    //     duration: const Duration(seconds: 2),
                    //   ),
                    // );
                  }
                },
              );
            },
            child: const Text(
              '확인',
              style: TextStyle(color: mainColor),
            ),
          ),
        ],
      ),
    );
  }

  // 팀원 제외하는 로직
  void removeMember(int index) {
    final member = applicants.value?[index].$1;

    if (member == null) return;

    Get.dialog(AlertDialog(
      content: Text('${member.nickname}님을 팀에서 제외하시겠습니까?'),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(Get.overlayContext!);
          },
          child: const Text('취소'),
        ),
        TextButton(
          onPressed: () {
            safeRequest(() => TeamRepository().kick(teamId.value, member.id))
                .then(
              (response) {
                if (response?.code == 200) {
                  _refetch();
                  Navigator.pop(Get.overlayContext!);
                } else {
                  Navigator.pop(Get.overlayContext!);
                  // Get.showSnackbar(
                  //   GetSnackBar(
                  //     message: response?.message ?? '팀원 제외에 실패했습니다.',
                  //     duration: const Duration(seconds: 2),
                  //   ),
                  // );
                }
              },
            );
          },
          child: const Text('확인'),
        ),
      ],
    ));
  }

  // 팀원 신청하는 로직
  void registerMember() async {
    Get.dialog(
      AlertDialog(
        content: const Text('팀원으로 신청하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(Get.overlayContext!);
            },
            child: const Text('취소'),
          ),
          TextButton(
            onPressed: () async {
              final response =
                  await safeRequest(() => TeamRepository().join(teamId.value));
              if (response?.code == 200) {
                _refetch();
                Navigator.pop(Get.overlayContext!);
              } else {
                Navigator.pop(Get.overlayContext!);
                // Get.showSnackbar(GetSnackBar(
                //   message: response?.message ?? '팀원 신청에 실패했습니다.',
                //   duration: const Duration(seconds: 2),
                // ));
              }
            },
            child: const Text('확인'),
          ),
        ],
      ),
    );
  }

  // 팀원 신청 취소하는 로직
  void withdrawMember() {
    Get.dialog(
      AlertDialog(
        content: const Text('팀원 신청을 취소하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(Get.overlayContext!);
            },
            child: const Text('취소'),
          ),
          TextButton(
            onPressed: () async {
              final response = await safeRequest(
                  () => TeamRepository().cancel(teamId.value));
              if (response?.code == 200) {
                LogHelper.print("REFRESH!");
                _fetchTeamInfo();
              }
              Navigator.pop(Get.overlayContext!);
            },
            child: const Text('확인'),
          ),
        ],
      ),
    );
  }

  // 체크박스 변경하는 로직
  void changeApprove(int index, bool isApprove) {
    applicants.value?[index] = (applicants.value![index].$1, isApprove);
    applicants.refresh();
  }
}
