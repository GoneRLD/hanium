import 'package:alumni_developer/colors.dart';
import 'package:alumni_developer/presentation/home/contest/detail/contest_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:skeletons/skeletons.dart';

import '../../../components/ellipsis_text.dart';
import '../../../components/hashtag_chip.dart';
import '../view/view_page.dart';

Widget buildArticle(
  int boardId,
  int postId,
  String title,
  String? imagePath,
  String nickname,
  String content,
  int likeCount,
  int commentCount,
  String date,
  List<String>? tags,
) {
  final ellipsisWidth = MediaQuery.of(Get.context!).size.width -
      32; // 귀차니즘 context 강제 주입할게요... 차후 교체합시다

  final isLike = false.obs; // 스프린트3 에서 작업 전 테스트용

  return InkWell(
    onTap: () {
      Get.to(
        () => const ViewPage(),
        arguments: {
          'boardId': boardId,
          'postId': postId,
        },
        preventDuplicates: false,
      );
    },
    child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              InkWell(
                onTap: () {
                  Get.showSnackbar(
                    const GetSnackBar(
                      message: 'TODO: 프로필 기능은 스프린트5에서 작업될 예정입니다.',
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                child: Row(
                  children: [
                    if (imagePath != null)
                      CircleAvatar(
                        radius: 12,
                        backgroundImage: NetworkImage(imagePath),
                      )
                    else
                      const CircleAvatar(
                        child: Icon(Icons.person),
                        foregroundColor: Colors.white,
                        backgroundColor: mainColor,
                      ),
                    const SizedBox(width: 8),
                    Text(
                      nickname,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: EllipsisText(
                    text: content,
                    maxWidth: ellipsisWidth,
                    // 다른 방법 없으려남...
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                        color: Colors.black),
                    maxLines: 2,
                    ellipsis: '... Read More',
                  ),
                ),
              ),
              if (tags != null)
                SizedBox(
                  height: 36,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (BuildContext context, int index) {
                      return Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            hashTagChip(tags[index], (_) {}),
                            if (index != tags.length - 1)
                              const SizedBox(width: 12)
                          ]);
                    },
                    itemCount: tags.length,
                  ),
                ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _buildAction(
                    true,
                    likeCount, // TOOD: 좋아요 개수
                    ObxValue(
                        (value) => Icon(
                              value.isTrue
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              size: 16,
                            ),
                        isLike),
                  ),
                  const SizedBox(width: 20),
                  _buildAction(
                    true,
                    commentCount, // TOOD: 댓글 개수
                    const Icon(
                      Icons.mode_comment_outlined,
                      size: 16,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      DateFormat.Md().format(DateTime.parse(date)),
                      style: const TextStyle(
                          color: Color(0xFFBDBDBD),
                          fontSize: 16,
                          fontWeight: FontWeight.w500),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Divider(
          thickness: 4,
          color: Color(0xFFF5F5F5),
        ),
      ],
    ),
  );
}

Widget buildContestArticle(
  int contestId,
  String title,
  String content,
  String? field,
  String poster,
  int likes,
  int teams,
) {
  final ellipsisWidth = MediaQuery.of(Get.context!).size.width -
      32; // 귀차니즘 context 강제 주입할게요... 차후 교체합시다

  final isLike = false.obs; // 스프린트3 에서 작업 전 테스트용

  final fields = field?.split(',');

  return InkWell(
    onTap: () {
      Get.to(
        () => const ContestDetailPage(),
        arguments: {'contestId': contestId},
        preventDuplicates: false,
      );
    },
    child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: EllipsisText(
                        text: content,
                        maxWidth: ellipsisWidth - 120,
                        // 다른 방법 없으려남...
                        style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                            color: Colors.black),
                        maxLines: 2,
                        ellipsis: '... Read More',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 112,
                    height: 63,
                    child: Image.network(
                      poster,
                      fit: BoxFit.fill,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              if (fields != null)
                SizedBox(
                  height: 36,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (BuildContext context, int index) {
                      return Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            hashTagChip(fields[index], (_) {}),
                            if (index != fields.length - 1)
                              const SizedBox(width: 12)
                          ]);
                    },
                    itemCount: fields.length,
                  ),
                ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _buildAction(
                    true,
                    likes,
                    ObxValue(
                        (value) => Icon(
                              value.isTrue
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              size: 16,
                            ),
                        isLike),
                  ),
                  const SizedBox(width: 20),
                  _buildAction(
                    true,
                    teams,
                    const Icon(
                      Icons.people_alt_outlined,
                      size: 16,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'D-8',
                      // DateFormat.Md().format(DateTime.parse(date)),
                      style: const TextStyle(
                          color: Color(0xFFBDBDBD),
                          fontSize: 16,
                          fontWeight: FontWeight.w500),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Divider(
          thickness: 4,
          color: Color(0xFFF5F5F5),
        ),
      ],
    ),
  );
}

Widget buildSkeletonArticle() {
  return const Column(
    children: [
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          children: [
            Row(
              children: [Expanded(child: SkeletonLine())],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                SkeletonAvatar(),
                SizedBox(width: 8),
                Expanded(
                    child: SkeletonLine(
                  style: SkeletonLineStyle(height: 48),
                )),
              ],
            ),
            SizedBox(height: 16),
            SkeletonLine(style: SkeletonLineStyle(height: 40)),
            // SkeletonLine()
          ],
        ),
      ),
      Divider(
        thickness: 4,
        color: Color(0xFFF5F5F5),
      ),
    ],
  );
}

Widget _buildAction(
  bool isChecked,
  int count,
  Widget widget,
) {
  return GestureDetector(
    child: Row(
      children: [
        widget,
        const SizedBox(width: 4),
        Text(
          count.toString(),
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}
