import 'package:alumni_developer/colors.dart';
import 'package:alumni_developer/data/model/contest/search/contest_search_item.dart';
import 'package:alumni_developer/presentation/components/hashtag_chip.dart';
import 'package:alumni_developer/presentation/home/board/board_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/model/post/article.dart';
import '../../components/search_text_field.dart';
import 'board_type.dart';
import 'component/article_widget.dart';
import 'search/article_search_page.dart';

Widget buildBoardScreen(BoardController controller) {
  return Center(
    child: Column(
      children: [
        _buildTabBar(controller.tabController),
        const SizedBox(
          height: 20,
        ),
        Expanded(
          child: TabBarView(
            controller: controller.tabController,
            children: BoardType.values.map((boardType) {
              return Obx(() {
                if (boardType != BoardType.contest) {
                  return _buildBoard(
                    boardType,
                    controller.articles
                        .where((p0) => p0.boardId == boardType.id)
                        .toList(),
                    controller.tagRank,
                    controller.isLoading.value,
                  );
                } else {
                  return _buildContestBoard(
                    boardType,
                    controller.contestSearchItems,
                    controller.isLoading.value,
                  );
                }
              });
            }).toList(),
          ),
        ),
      ],
    ),
  );
}

Widget _buildBoard(BoardType boardType, List<Article> articles,
    List<String> tagRank, bool isLoading) {
  return Column(
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Column(
              children: [
                buildSearchTextField(
                  readOnly: true,
                  onTap: () {
                    Get.to(
                      () => const ArticleSearchPage(),
                      arguments: {
                        'boardType': boardType,
                        'hashtag': '',
                      },
                      preventDuplicates: false,
                    );
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Text(
                      boardType.title,
                      style: TextStyle(
                          color: boardType == BoardType.techQNA
                              ? const Color(0xFF000000)
                              : const Color(0xFF000000),
                          fontSize: 24,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const Divider(color: Color(0xFFF5F5F5)),
                if (boardType == BoardType.techQNA && tagRank.isNotEmpty)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 24),
                        const Text(
                          '인기 태그',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 36,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              return Row(children: [
                                hashTagChip(tagRank[index], (hashtag) {
                                  Get.to(
                                    () => const ArticleSearchPage(),
                                    arguments: {
                                      'boardType': boardType,
                                      'hashtag': hashtag,
                                    },
                                    preventDuplicates: false,
                                  );
                                }),
                                if (index != tagRank.length - 1)
                                  const SizedBox(width: 12)
                              ]);
                            },
                            itemCount: tagRank.length,
                          ),
                        )
                      ],
                    ),
                  ),
              ],
            )
          ],
        ),
      ),
      const Divider(
        thickness: 4,
        color: Color(0xFFF5F5F5),
      ),
      if (isLoading)
        const Expanded(
          child: Padding(
            padding: EdgeInsets.fromLTRB(0, 0, 0, 200),
            child: Center(
              child: Text(
                'Loading...',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
        )
      else if (articles.isNotEmpty)
        Expanded(
          child: ListView.builder(
              key: PageStorageKey(boardType),
              itemBuilder: (context, index) {
                return buildArticle(
                  articles[index].boardId,
                  articles[index].postId,
                  articles[index].title,
                  articles[index].writer.imagePath,
                  articles[index].writer.nickname,
                  articles[index].content,
                  articles[index].likes,
                  articles[index].comments,
                  articles[index].createTime,
                  articles[index].hashTag,
                );
              },
              itemCount: articles.length,
              // articles.where((element) => element.boardId == boardType.id).length
              shrinkWrap: true),
        )
      else
        const Expanded(
          child: Padding(
            padding: EdgeInsets.fromLTRB(0, 0, 0, 200),
            child: Center(
              child: Text(
                '작성된 게시글이 없습니다. 😢',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
        )
    ],
  );
}

Widget _buildContestBoard(BoardType boardType, List<ContestSearchItem> articles, bool isLoading) {
  return Column(
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Column(
              children: [
                buildSearchTextField(
                  readOnly: true,
                  onTap: () {
                    Get.to(
                          () => const ArticleSearchPage(),
                      arguments: {
                        'boardType': boardType,
                        'hashtag': '',
                      },
                      preventDuplicates: false,
                    );
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Text(
                      boardType.title,
                      style: TextStyle(
                          color: boardType == BoardType.techQNA
                              ? const Color(0xFF000000)
                              : const Color(0xFF000000),
                          fontSize: 24,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const Divider(color: Color(0xFFF5F5F5)),
              ],
            )
          ],
        ),
      ),
      const Divider(
        thickness: 4,
        color: Color(0xFFF5F5F5),
      ),
      if (isLoading)
        const Expanded(
          child: Padding(
            padding: EdgeInsets.fromLTRB(0, 0, 0, 200),
            child: Center(
              child: Text(
                'Loading...',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
        )
      else if (articles.isNotEmpty)
        Expanded(
          child: ListView.builder(
              key: PageStorageKey(boardType),
              itemBuilder: (context, index) {
                return buildContestArticle(
                  articles[index].contestId,
                  articles[index].title,
                  articles[index].content,
                  articles[index].field,
                  articles[index].poster,
                  articles[index].likes,
                  articles[index].teams,
                );
              },
              itemCount: articles.length,
              // articles.where((element) => element.boardId == boardType.id).length
              shrinkWrap: true),
        )
      else
        const Expanded(
          child: Padding(
            padding: EdgeInsets.fromLTRB(0, 0, 0, 200),
            child: Center(
              child: Text(
                '작성된 게시글이 없습니다. 😢',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
        )
    ],
  );
}

Widget _buildTabBar(TabController tabController) {
  const boardTypes = BoardType.values;

  return Column(
    children: [
      TabBar(
        tabs: boardTypes.map(
          (boardType) {
            return Tab(text: boardType.name);
          },
        ).toList(),
        controller: tabController,
        labelColor: Colors.black,
        isScrollable: true,
        indicatorColor: mainColor
      ),
      const Divider(height: 1, color: Colors.black),
    ],
  );
}
