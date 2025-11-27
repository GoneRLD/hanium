import 'dart:async';

import 'package:alumni_developer/data/repository/contest_repository.dart';
import 'package:alumni_developer/data/repository/jwt_repository.dart';
import 'package:alumni_developer/data/repository/post_repository.dart';
import 'package:alumni_developer/presentation/home/board/board_type.dart';
import 'package:alumni_developer/support/safe_request.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/model/contest/search/contest_search_item.dart';
import '../../../data/model/post/article.dart';

class BoardController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController = TabController(length: 5, vsync: this);
  final searchedKeyword = ''.obs;

  final boardType = BoardType.free.obs;
  final hashTag = ''.obs;

  final RxList<String> tagRank = RxList<String>();

  final articles = <Article>[].obs;
  final contestSearchItems = <ContestSearchItem>[].obs;
  final isLoading = false.obs;

  StreamSubscription<dynamic>? _streamSubscription;

  @override
  void onInit() {
    _init();
    super.onInit();
  }

  void _init() async {
    if (Get.arguments != null && Get.arguments['boardType'] != null) {
      Future.delayed(
        Duration.zero,
        () => tabController.animateTo(Get.arguments['boardType'].index),
      );
    }

    fetchAndUpdateArticles();

    tabController.addListener(() {
      boardType.value = BoardType.values[tabController.index];
    });
  }

  void changeBoardType(BoardType type) {
    boardType.value = type;
    tabController.index = type.id - 1;
  }

  void fetchAndUpdateArticles() async {
    isLoading.value = true;
    tagRank.value = [];

    debugPrint(await JWTRepository().getAccessToken());
    _streamSubscription?.cancel();
    _streamSubscription = Stream.fromFuture(
      safeRequest(() => PostRepository().all()),
    ).handleError((onError) {
      isLoading.value = false;
    }).listen(
      (response) async {
        articles.value = response?.data ?? [];
        tagRank.value = response?.tagRank ?? [];
        isLoading.value = false;
      },
    );

    safeRequest(() => ContestRepository().fetchSearch(''))
        .then((value) => contestSearchItems.value = value?.data ?? []);
  }
}
