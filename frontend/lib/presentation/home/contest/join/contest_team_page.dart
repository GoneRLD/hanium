import 'package:alumni_developer/data/model/team/all/member.dart';
import 'package:alumni_developer/presentation/home/contest/join/contest_team_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletons/skeletons.dart';

import '../../../../colors.dart';

class ContestTeamPage extends StatelessWidget {
  const ContestTeamPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ContestTeamController());

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Obx(
              () {
                return _buildHeader(
                  title: '신청자 목록',
                  applicantCount: controller.applicantCounts.value,
                  actionText: controller.isFullMember.isTrue ? '모집 마감' : null,
                  actionText2: controller.isOwner.isTrue
                      ? '팀원 승인'
                      : controller.isAlreadyMember.value == true
                          ? '신청 취소'
                          : controller.isAlreadyMember.value == false
                              ? '팀원 신청'
                              : null,
                  onBackPressed: Get.back,
                  onAction: controller.close,
                  onAction2: controller.action,
                );
              },
            ),
            Expanded(
              child: ObxValue(
                (_applicants) {
                  final applicants = _applicants.value;

                  if (applicants == null) {
                    return SkeletonListView(
                      item: const SkeletonAvatar(
                        style: SkeletonAvatarStyle(
                          height: 80,
                          padding: EdgeInsets.fromLTRB(0, 0, 0, 8),
                        ),
                      ),
                      padding: const EdgeInsets.all(16),
                    );
                  } else if (controller.isOwner.isTrue) {
                    return _buildOwnerTeamList(applicants, controller);
                  } else {
                    return _buildMemberTeamList(applicants, controller);
                  }
                },
                controller.applicants,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOwnerTeamList(
    List<(Member, bool)> applicants,
    ContestTeamController controller,
  ) {
    return ListView.builder(
      itemCount: applicants.length,
      itemBuilder: (context, index) {
        final applicant = applicants[index];
        return _buildItem(
          isOwner: controller.isOwner.value,
          interests: applicant.$1.interest,
          isMember: applicant.$1.approve,
          isApprove: applicant.$2,
          name: applicant.$1.nickname,
          universityName: applicant.$1.univ,
          majorName: applicant.$1.major,
          profilePath: applicant.$1.imagePath,
          date: '',
          onOpenProfile: (name) => () {
            Get.showSnackbar(const GetSnackBar(
              message: 'TODO: 프로필 기능은 스프린트5에서 작업될 예정입니다.',
              duration: Duration(seconds: 2),
            ));
          },
          onRemoveMember: () => controller.removeMember(index),
          onChangeApprove: (isApprove) =>
              controller.changeApprove(index, isApprove),
        );
      },
      shrinkWrap: true,
    );
  }

  Widget _buildMemberTeamList(
    List<(Member, bool)> applicants,
    ContestTeamController controller,
  ) {
    return ListView.builder(
      itemCount: applicants.length,
      itemBuilder: (context, index) {
        final applicant = applicants[index];
        return _buildItem(
          isOwner: controller.isOwner.value,
          interests: applicant.$1.interest,
          isMember: applicant.$1.approve,
          isApprove: applicant.$2,
          name: applicant.$1.nickname,
          universityName: applicant.$1.univ,
          majorName: applicant.$1.major,
          profilePath: applicant.$1.imagePath,
          date: '',
          onOpenProfile: (name) => () {
            Get.showSnackbar(const GetSnackBar(
              message: 'TODO: 프로필 기능은 스프린트5에서 작업될 예정입니다.',
              duration: Duration(seconds: 2),
            ));
          },
          onRemoveMember: () => controller.removeMember(index),
        );
      },
      shrinkWrap: true,
    );
  }

  Widget _buildHeader({
    required String title,
    required (int, int) applicantCount,
    required String? actionText,
    required String? actionText2,
    required Function() onBackPressed,
    required Function() onAction,
    required Function() onAction2,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: onBackPressed,
                    borderRadius: BorderRadius.circular(100),
                    child: Ink(
                      child: const Padding(
                        padding: EdgeInsets.all(8),
                        child: Icon(Icons.arrow_back),
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${applicantCount.$1}/${applicantCount.$2}',
                    style: const TextStyle(
                      color: Color(0xFFBDBDBD),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  if (actionText != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 0, 8, 0),
                      child: InkWell(
                        onTap: onAction,
                        borderRadius: BorderRadius.circular(100),
                        child: Ink(
                          decoration: BoxDecoration(
                            color: mainColor,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            child: Text(
                              actionText,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (actionText2 != null)
                    InkWell(
                      onTap: onAction2,
                      borderRadius: BorderRadius.circular(100),
                      child: Ink(
                        decoration: BoxDecoration(
                          color: mainColor,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          child: Text(
                            actionText2,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        const Divider(color: Color(0xFF979797), height: 1),
      ],
    );
  }

  Widget _buildItem({
    required bool isOwner,
    required bool isMember,
    required bool isApprove,
    required String name,
    required String universityName,
    required String majorName,
    required String? profilePath,
    required String date,
    required List<String> interests,
    required Function(String) onOpenProfile,
    required Function() onRemoveMember,
    Function(bool)? onChangeApprove,
  }) {
    return Container(
      color: isMember ? const Color(0xFFD9D9D9) : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: 32,
                              height: 32,
                              child: Material(
                                child: InkWell(
                                  onTap: onOpenProfile(name),
                                  borderRadius: BorderRadius.circular(100),
                                  child: Container(
                                    color: isMember
                                        ? const Color(0xFFD9D9D9)
                                        : Colors.white,
                                    child: profilePath != null
                                        ? CircleAvatar(
                                            backgroundImage: null != profilePath
                                                ? NetworkImage(profilePath)
                                                : null,
                                          )
                                        : const CircleAvatar(
                                            foregroundColor: Colors.white,
                                            backgroundColor: mainColor,
                                            child: Icon(Icons.person),
                                          ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 8),
                              Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: SizedBox(
                                  height: 28,
                                  child: Text(
                                    name,
                                    style: const TextStyle(
                                      color: Color(0xFF979797),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      height: 1.2,
                                    ),
                                  ),
                                ),
                              ),
                              Text(
                                '$universityName $majorName',
                                style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    height: 1.2),
                              ),
                              Text(
                                '관심분야: ${interests.join(', ').isEmpty ? '없음' : interests.join(', ')}',
                                style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    height: 1.2),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 8),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        date,
                        style: const TextStyle(
                          color: Color(0xFF979797),
                          fontSize: 12,
                          height: 1.2,
                        ),
                      ),
                      if (isOwner)
                        if (isMember)
                          _buildRemoveTeamButton(onRemoveMember)
                        else
                          Checkbox(
                            value: isApprove,
                            onChanged: (value) {
                              if (value != null && onChangeApprove != null) {
                                onChangeApprove(value);
                              }
                            },
                            fillColor: MaterialStateProperty.all(mainColor),
                            checkColor: Colors.white,
                          )
                      else
                        const SizedBox(width: 12),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Padding _buildRemoveTeamButton(Function() onRemoveMember) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: InkWell(
        onTap: onRemoveMember,
        borderRadius: BorderRadius.circular(100),
        child: Ink(
          child: Container(
            decoration: BoxDecoration(
              color: mainColor,
              borderRadius: BorderRadius.circular(100),
            ),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Text(
                '승인 취소',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
