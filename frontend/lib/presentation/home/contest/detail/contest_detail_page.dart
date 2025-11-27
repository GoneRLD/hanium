import 'package:alumni_developer/data/model/contest/detail/contest_team.dart';
import 'package:alumni_developer/log_helper.dart';
import 'package:alumni_developer/presentation/components/hashtag_chip.dart';
import 'package:alumni_developer/presentation/home/board/board_type.dart';
import 'package:alumni_developer/presentation/home/contest/create_team/contest_create_team_page.dart';
import 'package:alumni_developer/presentation/home/contest/join/contest_team_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../colors.dart';
import '../../../components/ellipsis_text.dart';
import '../../board/view/view_page.dart';
import 'contest_detail_controller.dart';

class ContestDetailPage extends StatelessWidget {
  const ContestDetailPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ContestDetailController());

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(() => Get.back()),
            ObxValue(
              (res) {
                final contest = controller.contestDetailResponse.value?.data;

                if (contest == null) {
                  return const Expanded(
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                } else {
                  return _buildContent(
                    title: contest.title,
                    content: contest.content,
                    poster: contest.poster,
                    link: contest.link,
                    fields: contest.field.split(","),
                    teams: contest.teamList ?? [],
                    onOpenLink: (link) {
                      launchUrl(Uri.parse(link));
                      debugPrint('asd');
                    },
                  );
                }
              },
              controller.contestDetailResponse,
            ),
            Obx(
              () {
                return _buildFooter(
                  controller.likes.value,
                  controller.isLike.value,
                  () => Get.to(() => const ContestCreateTeamPage(), arguments: {
                    'contestId': controller.contestId,
                  }),
                  () => controller.changeFavorite(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(Function() onBackPressed) {
    return Column(
      children: [
        Row(
          children: [
            IconButton(
              onPressed: onBackPressed,
              icon: const Icon(Icons.arrow_back),
            ),
            const Text(
              "공모전 정보",
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            )
          ],
        ),
        const Divider(color: Color(0xFF979797)),
      ],
    );
  }

  Widget _buildContent({
    required String title,
    required String content,
    required String link,
    required String poster,
    required List<String> fields,
    required List<ContestTeam> teams,
    required Function(String) onOpenLink,
  }) {
    return Expanded(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Column(
            children: [
              Row(
                children: [
                  SizedBox(
                    height: 80,
                    child: AspectRatio(
                      aspectRatio: 1.45,
                      child: Image.network(
                        poster,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SizedBox(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title),
                          const SizedBox(height: 8),
                          InkWell(
                            onTap: () => onOpenLink(link),
                            child: Text(link),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children:
                            fields.map((e) => _buildFieldItem(e)).toList(),
                      ),
                    ),
                  )
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Divider(
                  color: Color(0xFFF5F5F5),
                  thickness: 1,
                ),
              ),
              Text(content),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Image.network(poster),
              ),
              _buildTeams(teams),
            ],
          ),
        ),
      ),
    );
  }

  Row _buildFieldItem(String e) =>
      Row(children: [hashTagChip(e, (p0) => null), const SizedBox(width: 8)]);

  Widget _buildTeams(List<ContestTeam> teams) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Divider(
            color: Color(0xFFF5F5F5),
            thickness: 1,
          ),
        ),
        const Text(
          '팀원 모집',
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
        ),
        Column(
          children: teams
              .map(
                (team) => buildTeamArticle(
                  BoardType.contest.id,
                  team.id,
                  team.writer.imagePath,
                  team.writer.nickname,
                  team.title,
                  team.createTime,
                  team.region,
                  (team.current, team.total),
                  (postId) {
                    // TODO 팀원 모집 게시글로 이동. 지금은 팀원 관리로 이동하게 해둠
                    Get.to(
                      const ContestTeamPage(),
                      arguments: {
                        'teamId': team.id,
                      },
                    );
                    // Get.to(
                    //   () => const ViewPage(),
                    //   arguments: {
                    //     'boardId': e.id,
                    //     'postId': postId,
                    //   },
                    //   preventDuplicates: false,
                    // );
                  },
                ),
              )
              .toList(),
        )
      ],
    );
  }

  Widget _buildFooter(int favoriteCount, bool isFavorite,
      Function() onTapCreateTeam, Function() onTapFavorite) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FilledButton(
              onPressed: onTapCreateTeam,
              style: ButtonStyle(backgroundColor: MaterialStateProperty.all<Color>(mainColor)),
              child: const Text('   팀 생성   ')),
          Material(
            child: InkWell(
              onTap: onTapFavorite,
              child: Row(
                children: [
                  Icon(isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: Colors.black, size: 20),
                  const SizedBox(width: 4),
                  Text(
                    favoriteCount.toString(),
                    style: const TextStyle(color: Colors.black),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTeamArticle(
    int boardId,
    int postId,
    String? imagePath,
    String nickname,
    String content,
    String date,
    String region,
    (int, int) members,
    Function(int) onMoveToTeamPage,
  ) {
    final ellipsisWidth = MediaQuery.of(Get.context!).size.width -
        32; // 귀차니즘 context 강제 주입할게요... 차후 교체합시다

    return InkWell(
      onTap: () {
        onMoveToTeamPage(postId);
      },
      child: Column(
        children: [
          const SizedBox(height: 12),
          Column(
            children: [
              Row(
                children: [
                  if (imagePath != null)
                    CircleAvatar(
                      radius: 12,
                      backgroundImage: NetworkImage(imagePath),
                    )
                  else
                    const CircleAvatar(
                      foregroundColor: Colors.white,
                      backgroundColor: mainColor,
                      child: Icon(Icons.person),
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
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('활동지역 : $region',
                          style: const TextStyle(fontSize: 14)),
                      Text('현재 팀원 : ${members.$1}/${members.$2}',
                          style: const TextStyle(fontSize: 14)),
                    ],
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
          const SizedBox(height: 8),
          Container(
              color: const Color(0xFFC8C8C8),
              width: double.infinity,
              height: 1),
        ],
      ),
    );
  }
}
