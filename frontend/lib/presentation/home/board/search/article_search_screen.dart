import 'package:alumni_developer/presentation/home/board/search/article_search_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletons/skeletons.dart';

import '../../../../data/model/contest/search/contest_search_item.dart';
import '../../../../data/model/post/article.dart';
import '../../../../data/model/post/tag/tag.dart';
import '../../../components/search_text_field.dart';
import '../board_type.dart';
import '../component/article_widget.dart';
import 'article_search_screen_state.dart';

Widget buildArticleSearchScreen(ArticleSearchController controller) {
  return Scaffold(
    body: Container(
      color: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(
              controller.textEditingController,
              controller.focusNode,
              controller.hintText,
              onSearch: controller.search,
              onShowInput: () {
                controller.changeScreenState(ArticleSearchScreenState.input);
              },
              onBack: Get.back,
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Obx(
                () {
                  switch (controller.screenState.value) {
                    case ArticleSearchScreenState.input:
                      return _buildSearchListScreen(controller.search);
                    case ArticleSearchScreenState.tag:
                      return _buildTagListScreen(
                          controller.sortedTags, controller.selectTag);
                    case ArticleSearchScreenState.searching:
                      return _buildSearchingScreen();
                    case ArticleSearchScreenState.result:
                      return _buildSearchResultScreen(
                        controller.boardType,
                        controller.articles,
                        controller.contestSearchItems,
                      );
                  }
                },
              ),
            )
          ],
        ),
      ),
    ),
  );
}

Widget _buildSearchingScreen() {
  return SkeletonListView(
    item: buildSkeletonArticle(),
    scrollable: true,
    padding: const EdgeInsets.all(0),
  );
}

Widget _buildHeader(
  TextEditingController textEditingController,
  FocusNode focusNode,
  String hintText, {
  required Function(String) onSearch,
  required Function() onShowInput,
  required Function() onBack,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(
      children: [
        IconButton(
          onPressed: Get.back,
          icon: const Icon(Icons.arrow_back),
        ),
        Expanded(
          child: buildSearchTextField(
            controller: textEditingController,
            focusNode: focusNode,
            hintText: hintText,
            onSearch: (String text) {
              focusNode.unfocus();
              onSearch(text);
            },
            onTap: onShowInput,
          ),
        ),
        const SizedBox(
          width: 16,
        )
      ],
    ),
  );
}

Widget _buildTagListScreen(List<Tag> tags, Function(String) onSearch) {
  return Column(
    children: [
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            '태그 선택',
            style: TextStyle(
              color: Color(0xFF090A0A),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      const SizedBox(height: 16),
      Expanded(
        child: ListView.builder(
          itemBuilder: (context, index) {
            return _buildHistoryItem('#${tags[index].name}', onSearch);
          },
          itemCount: tags.length,
          shrinkWrap: true,
        ),
      ),
    ],
  );
}

Widget _buildSearchListScreen(Function(String) onSearch) {
  return const Column(
    children: [
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            '',
            style: TextStyle(
              color: Color(0xFF090A0A),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      SizedBox(height: 16),
      Expanded(
        child: Column(
          children: [
            SizedBox(height: 96),
            FractionallySizedBox(
              widthFactor: 0.32,
              child: FittedBox(
                child: Icon(
                  Icons.search,
                  color: Color(0xFFA9A9A9),
                ),
              ),
            ),
            SizedBox(height: 40),
            Text(
              '현재 게시판의 글을 검색해 보세요',
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

Widget _buildSearchResultScreen(
  BoardType boardType,
  List<Article> articles,
  List<ContestSearchItem> contestSearchItems,
) {
  return Column(
    children: [
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            boardType.title,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      const Divider(
        thickness: 4,
        color: Color(0xFFF5F5F5),
      ),
      if (articles.isNotEmpty)
        Expanded(
          child: ListView.builder(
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
              shrinkWrap: true),
        )
      else if (contestSearchItems.isNotEmpty)
        Expanded(
          child: ListView.builder(
              itemBuilder: (context, index) {
                return buildContestArticle(
                  contestSearchItems[index].contestId,
                  contestSearchItems[index].title,
                  contestSearchItems[index].content,
                  contestSearchItems[index].field,
                  contestSearchItems[index].poster,
                  contestSearchItems[index].likes,
                  contestSearchItems[index].teams,
                );
              },
              itemCount: contestSearchItems.length,
              shrinkWrap: true),
        )
      else
        const Expanded(
          child: Padding(
            padding: EdgeInsets.fromLTRB(0, 0, 0, 200),
            child: Center(
              child: Text(
                '검색 결과가 없습니다. 😢',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
        ),
    ],
  );
}

Widget _buildHistoryItem(String text, Function(String) onSearch) {
  return Row(
    children: [
      Expanded(
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              onSearch(text);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Text(
                text,
                style: const TextStyle(color: Color(0xFF090A0A), fontSize: 16),
              ),
            ),
          ),
        ),
      )
    ],
  );
}
