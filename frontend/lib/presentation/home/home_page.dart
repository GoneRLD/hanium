import 'package:alumni_developer/colors.dart';
import 'package:alumni_developer/data/model/home/home_article.dart';
import 'package:alumni_developer/presentation/home/board/board_type.dart';
import 'package:alumni_developer/presentation/home/board/view/view_page.dart';
import 'package:alumni_developer/presentation/home/home_controller.dart';
import 'package:alumni_developer/presentation/home/setting/setting_page.dart';
import 'package:alumni_developer/supports/map_indexed.dart';
import 'package:alumni_developer/supports/take.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/model/home/home_contest.dart';

class HomePage extends StatelessWidget {
  HomePage({this.onNavigateToContest, this.onNavigateToContestDetail, Key? key})
      : super(key: key);

  Function()? onNavigateToContest;
  Function(int)? onNavigateToContestDetail;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        children: [
          ObxValue(
            (profile) => _buildProfileHeader(
              controller.profile.value?.university ?? '-',
              controller.profile.value?.major ?? '-',
              profilePath: controller.profile.value?.profileImage,
              () => Get.to(const SettingPage()),
            ),
            controller.profile,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              children: [
                Column(
                  children: [
                    ObxValue(
                      (contests) => _buildContestSection(
                        contests.value ?? [],
                        onNavigateToContest ?? () {},
                        onNavigateToContestDetail ?? (boardId) {},
                      ),
                      controller.contests,
                    ),
                    const SizedBox(height: 16),
                    ObxValue(
                      (p0) => _buildHotSection(
                        controller.popularPosts.value,
                        (boardId, postId) => Get.to(
                          const ViewPage(),
                          arguments: {
                            'boardId': boardId,
                            'postId': postId,
                          },
                        ),
                      ),
                      controller.popularPosts,
                    )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHotSection(List<HomeArticle>? articles,
      Function(int boardId, int postId) onMoveToDetail) {
    return Column(
      children: [
        _buildSectionHeader('인기글'),
        const SizedBox(
          height: 20,
        ),
        if (articles == null)
          const Center(
            child: CircularProgressIndicator(),
          )
        else
          SizedBox(
            child: Wrap(
              runSpacing: 16,
              children: articles
                  .map(
                    (article) => _buildHotArticle(
                      article.title,
                      article.content.take(50),
                      BoardType.values[article.boardId - 1].title,
                      article.writer.nickname,
                      () {
                        onMoveToDetail(article.boardId, article.postId);
                      },
                    ),
                  )
                  .toList(),
            ),
          ),
        SizedBox(height: 16),
      ],
    );
  }

  Widget _buildHotArticle(
    String title,
    String content,
    String boardName,
    String writerName,
    Function() onTap,
  ) {
    return Material(
      child: InkWell(
        onTap: onTap,
        borderRadius: const BorderRadius.all(Radius.circular(16)),
        child: Ink(
          decoration: const BoxDecoration(
            color: Color(0xFFF3F2F2),
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        content,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _buildHotArticleChip(boardName),
                          const SizedBox(width: 8),
                          _buildHotArticleChip(writerName),
                        ],
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Container _buildHotArticleChip(String text) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFCFC7C7)),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        child: Text(
          text,
          style: const TextStyle(
            color: Color(0xFF443C3C),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(
      String name1, String name2, Function() onTapProfile,
      {String? profilePath}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '동문개발자',
              style: TextStyle(
                  color: mainColor, fontSize: 14, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 8),
            Text(
              '$name1',
              style: const TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              '$name2',
              style: const TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            )
          ],
        ),
        if (profilePath == null)
          GestureDetector(
            onTap: onTapProfile,
            child: const SizedBox(
              width: 60,
              height: 60,
              child: CircleAvatar(
                backgroundColor: Colors.black,
                child: Icon(
                  Icons.person,
                  color: Colors.white,
                  size: 40,
                ),
              ),
            ),
          )
        else
          GestureDetector(
            onTap: onTapProfile,
            child: SizedBox(
              width: 60,
              height: 60,
              child: CircleAvatar(
                backgroundImage: AssetImage(profilePath),
              ),
            ),
          ),
      ],
    );
  }

  Row _buildSectionHeader(String title,
      {String? extraButtonText, Function()? onExtraPressed}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: const TextStyle(
              color: Color(0xFF030303),
              fontSize: 20,
              fontWeight: FontWeight.bold),
        ),
        if (extraButtonText != null)
          TextButton(
            onPressed: onExtraPressed,
            child: Text(
              extraButtonText,
              style: const TextStyle(
                  color: mainColor, fontSize: 18, fontWeight: FontWeight.w400),
            ),
          ),
      ],
    );
  }

  Widget _buildContestSection(
    List<HomeContest> contests,
    Function() onNavigateToContestBoard,
    Function(int) onNavigateToContestDetail,
  ) {
    return Column(
      children: [
        _buildSectionHeader(
          '공모전 모집',
          extraButtonText: '전체 보기',
          onExtraPressed: () {
            onNavigateToContestBoard();
          },
        ),
        Row(
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: contests.mapIndexed(
                    (index, contest) {
                      return Row(
                        children: [
                          if (index != 0) const SizedBox(width: 16),
                          _buildContestItem(
                            contestId: contest.contestId,
                            title: contest.title,
                            period: contest.period,
                            poster: contest.poster,
                            onTap: () {
                              onNavigateToContestDetail(contest.contestId);
                            },
                          ),
                        ],
                      );
                    },
                  ).toList(),
                ),
              ),
            )
          ],
        ),
      ],
    );
  }
}

Widget _buildContestItem({
  required int contestId,
  required String title,
  required String period,
  required String poster,
  required Function() onTap,
}) {
  final width = Get.width - 128;

  return SizedBox(
    width: width,
    child: Material(
      child: InkWell(
        onTap: onTap,
        borderRadius: const BorderRadius.all(Radius.circular(16)),
        child: Ink(
          decoration: const BoxDecoration(
            color: Color(0xFFF3F2F2),
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                SizedBox(
                  width: 64,
                  child: Image.network(poster),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              period,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
