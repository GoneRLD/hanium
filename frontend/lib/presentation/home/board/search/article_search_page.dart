import 'package:alumni_developer/presentation/home/board/search/article_search_controller.dart';
import 'package:alumni_developer/presentation/home/board/search/article_search_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ArticleSearchPage extends StatelessWidget {
  const ArticleSearchPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final tag = DateTime
        .now()
        .millisecondsSinceEpoch
        .toString();

    final controller =
    Get.put<ArticleSearchController>(ArticleSearchController(), tag: tag);

    return buildArticleSearchScreen(controller);
  }
}

