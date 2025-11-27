import 'package:alumni_developer/data/model/contest/search/contest_search_item.dart';
import 'package:alumni_developer/data/model/tag/tag_repository.dart';
import 'package:alumni_developer/data/repository/contest_repository.dart';
import 'package:alumni_developer/data/repository/post_repository.dart';
import 'package:alumni_developer/presentation/home/board/board_type.dart';
import 'package:alumni_developer/presentation/home/board/search/article_search_screen_state.dart';
import 'package:alumni_developer/support/safe_request.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart' as RxDart;

import '../../../../data/model/post/article.dart';
import '../../../../data/model/post/tag/tag.dart';

class ArticleSearchController extends GetxController {
  // UI Status
  final screenState = ArticleSearchScreenState.input.obs;

  final TextEditingController textEditingController = TextEditingController();
  final focusNode = FocusNode();

  final _isSearching = false.obs;
  String hintText = '';

  // Board Data
  late BoardType boardType;
  String? _hashtag;

  final articles = <Article>[].obs;
  final contestSearchItems = <ContestSearchItem>[].obs;

  // Tag
  final _tags = <Tag>[].obs;
  final _lastWord = ''.obs;
  late final sortedTags = RxList<Tag>()
    ..bindStream(RxDart.Rx.combineLatest2(
        _tags.stream,
        _lastWord.stream.where((word) => word.isNotEmpty),
        (tags, word) => tags
            .where((tag) => tag.name
                .toLowerCase()
                .contains(word.substring(1, word.length).toLowerCase()))
            .toList()));

  @override
  void onInit() {
    super.onInit();
    _init();
  }

  void _init() {
    _initData();
    _initUI();
    _initListeners();
  }

  void _initData() async {
    if (Get.arguments != null && Get.arguments['boardType'] != null) {
      sortedTags;

      boardType = Get.arguments['boardType'];
      _hashtag = Get.arguments['hashtag'];

      if (_hashtag?.isNotEmpty == true) {
        search("#$_hashtag");
      } else {
        focusNode.requestFocus();
      }

      try {
        // TODO: 차후 태그 API를 매번 불러오는 대신 Splash에서 받아올 수 있도록 리팩토링
        _tags.value = (await TagRepository().all()).data;
      } catch (e) {
        Get.showSnackbar(const GetSnackBar(
          message: '오류가 발생하였습니다!',
        ));
      }
    } else {
      Future.delayed(const Duration(), () {
        Get.back();
      });
    }
  }

  void _initUI() {
    if (boardType == BoardType.techQNA) {
      hintText = '글 제목, 해시태그를 입력해주세요';
    } else {
      hintText = '글 제목을 입력해주세요';
    }
  }

  void _initListeners() {
    textEditingController.addListener(() {
      if (textEditingController.text.isNotEmpty &&
          textEditingController.text[0] == ' ') {
        textEditingController.text = '';
      }
      final text = textEditingController.text;
      _lastWord.value = text.split(' ').last;
      final isTag = _lastWord.startsWith('#');

      changeScreenState(isTag
          ? ArticleSearchScreenState.tag
          : ArticleSearchScreenState.input);

      textEditingController.selection = TextSelection.fromPosition(
        TextPosition(offset: textEditingController.text.length),
      );

      _preventUnknownTag();
    });
  }

  bool _preventUnknownTag() {
    if (textEditingController.text.isNotEmpty &&
        textEditingController.text
                .substring(textEditingController.text.length - 1) ==
            ' ') {
      final lastTag = textEditingController.text
          .split('#')
          .last
          .split(' ')
          .first
          .toLowerCase();
      final isContainsLastTag =
          _tags.map((element) => element.name.toLowerCase()).contains(lastTag);

      if (!isContainsLastTag) {
        if (textEditingController.text.contains(' #$lastTag')) {
          textEditingController.text =
              textEditingController.text.replaceFirst(' #$lastTag', '');
        } else if (textEditingController.text.contains('#$lastTag')) {
          textEditingController.text =
              textEditingController.text.replaceFirst('#$lastTag', '');
        }

        Get.showSnackbar(const GetSnackBar(
          message: '목록에 있는 태그를 입력해주세요!',
          duration: Duration(seconds: 2),
        ));

        return false;
      } else {
        return true;
      }
    } else {
      return true;
    }
  }

  void selectTag(String tag) {
    textEditingController.text = textEditingController.text.replaceFirst(
        _lastWord, '', textEditingController.text.lastIndexOf(_lastWord));
    textEditingController.text += '$tag ';
  }

  void search(String keyword) async {
    if (keyword.isEmpty || !_preventUnknownTag()) {
      return;
    }

    textEditingController.text = keyword;
    screenState.value = ArticleSearchScreenState.searching;

    _isSearching.value = true;
    try {
      if (boardType == BoardType.contest) {
        searchContest(keyword);
      } else {
        searchArticle(keyword);
      }
    } catch (e) {
      Get.showSnackbar(const GetSnackBar(
        message: '오류가 발생하였습니다!',
      ));
    } finally {
      _isSearching.value = false;
      screenState.value = ArticleSearchScreenState.result;
    }
  }

  void searchArticle(String keyword) async {
    var regex = RegExp(r'#([a-zA-Z0-9ㄱ-ㅎ|ㅏ-ㅣ|가-힣+-.]+)');
    var matches = regex.allMatches(keyword);

    List<String?>? hashtags = matches.map((e) => e[1]).toList();

    if (boardType != BoardType.techQNA) {
      hashtags = null;
    }

    final content = keyword.replaceAll(regex, '').trim();
    articles.value = (await safeRequest(() => PostRepository().search(boardType.id, hashtags, content)))?.data ?? [];
  }

  void searchContest(String keyword) async {
    contestSearchItems.value = (await safeRequest(() => ContestRepository().fetchSearch(keyword)))?.data ?? [];
  }

  void changeScreenState(ArticleSearchScreenState state) {
    screenState.value = state;
  }
}
