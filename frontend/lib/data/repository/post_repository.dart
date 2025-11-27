import 'package:alumni_developer/data/model/post/article.dart';
import 'package:alumni_developer/data/model/post/comment/comment_request.dart';
import 'package:alumni_developer/data/model/post/search/search_response.dart';
import 'package:alumni_developer/data/model/post/view/view_response.dart';
import 'package:alumni_developer/data/remote/app_get_connect.dart';
import 'package:alumni_developer/data/repository/temp_article.dart';
import 'package:alumni_developer/log_helper.dart';
import 'package:flutter/cupertino.dart';

import '../model/base_response.dart';
import '../model/post/all/all_response.dart';
import '../model/post/create/posting_request.dart';
import '../model/post/edit/post_edit_request.dart';

class PostRepository extends AppGetConnect {
  Future<BaseResponse> posting(PostingRequest request) async {
    final response = await post('/post/create', request.toJson());
    // LogHelper.print(request.hashtags.map((e) => "#$e"));
    LogHelper.print(request.toJson());
    LogHelper.print(response.bodyString);
    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> editArticle(int postId, PostEditRequest request) async {
    final response = await put('/post/$postId', request.toJson());
    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> deleteArticle(int postId) async {
    final response = await delete('/post/$postId');
    return BaseResponse.fromJson(response.body);
  }

  //댓글
  Future<BaseResponse> postComment(int postId, CommentRequest request) async {
    final response = await post('/comment/$postId', request.toJson());
    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> deleteComment(int commentId) async {
    final response = await delete('/comment/$commentId');
    return BaseResponse.fromJson(response.body);
  }

//댓글

  //대댓글
  Future<BaseResponse> postRecomment(
      int commentId, CommentRequest request) async {
    final response =
        await post('/comment/recomment/$commentId', request.toJson());
    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> deleteRecomment(int commentId) async {
    final response = await delete('/comment/recomment/$commentId');
    return BaseResponse.fromJson(response.body);
  }

  //대댓글

  //좋아요
  Future<BaseResponse> articleLiked(int postId) async {
    final response = await post('/post/$postId', null);
    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> commentLiked(int commentId) async {
    final response = await post('/post/$commentId', null);
    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> recommentLiked(int commentId) async {
    final response = await post('/comment/recomment/$commentId', null);
    return BaseResponse.fromJson(response.body);
  }

  //좋아요

  Future<ViewResponse> view(int postId) async {
    debugPrint('view API - postId: $postId');
    final response = await get('/post/$postId');
    return ViewResponse.fromJson(response.body);
  }

  Future<SearchResponse> search(
      int id, List<String?>? hashTag, String content) async {
    final hashTagString =
        hashTag?.toString().replaceAll('[', '').replaceAll(']', '');
    debugPrint('id: $id, hashTag: $hashTagString, content: $content');

    LogHelper.print('search: $hashTagString');
    final response = await get("/post/search", query: {
      'id': id.toString(),
      if (hashTagString != null) 'hashTag': hashTagString,
      'content': content,
    });

    debugPrint(response.bodyString);
    return SearchResponse.fromJson(response.body);
  }

  Future<AllResponse> all() async {
    final response = await get('/post/all');
    return AllResponse.fromJson(response.body);
  }

  // Future<AllResponse> dummyAll() async {
  //   final response = AllResponse(200, 'message', count: 0, tagRank: [
  //     'Kotlin',
  //     'Java',
  //     'PHP'
  //   ], data: [
  //     Article(
  //         boardId: 1,
  //         postId: 1,
  //         title: '안녕하세요',
  //         content: '반가워요 처음 가입했어요',
  //         hashTag: [],
  //         createTime: DateTime.now().toString(),
  //         likes: 100,
  //         comments: 12,
  //         writer: Writer(
  //           id: 1,
  //           nickname: '팡무',
  //           imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
  //         ),
  //         commentList: CommentList(commentList: <Comment>[
  //           Comment(
  //               id: 3,
  //               likes: 100,
  //               content: "재밌다",
  //               writer: Writer(
  //                 id: 1,
  //                 nickname: '팡무',
  //                 imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
  //               ),
  //               recommentList: RecommentList(recommentList: <Recomment>[
  //                 Recomment(
  //                     id: 4,
  //                     likes: 50,
  //                     content: "헐",
  //                     writer: Writer(
  //                       id: 1,
  //                       nickname: '팡무',
  //                       imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
  //                     ))
  //               ]))
  //         ])),
  //     Article(
  //         boardId: 2,
  //         postId: 2,
  //         title: '안녕 친구들',
  //         content: '우리 대학교에도 코틀린 좋아하는 사람 있나',
  //         hashTag: [],
  //         createTime: DateTime.now().toIso8601String(),
  //         likes: 100,
  //         comments: 20,
  //         writer: Writer(
  //           id: 1,
  //           nickname: '데이비드 베컴',
  //           imagePath:
  //               'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
  //         ),
  //         commentList: CommentList(
  //             content: "댓글",
  //             id: 1,
  //             writer: Writer(
  //               id: 1,
  //               nickname: '데이비드 베컴',
  //               imagePath:
  //                   'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
  //             ),
  //             likes: 100,
  //             recommentList: RecommentList(
  //                 content: "대댓글",
  //                 id: 1,
  //                 writer: Writer(
  //                   id: 1,
  //                   nickname: '팡무',
  //                   imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
  //                 ),
  //                 likes: 50))),
  //     Article(
  //         boardId: 2,
  //         postId: 3,
  //         title: '교내 코틀린 스터디 만들 사람?',
  //         content: '나 코틀린 공부할꺼임 같이하자 ㄱㄱ',
  //         hashTag: [],
  //         createTime: DateTime.now().toIso8601String(),
  //         likes: 100,
  //         comments: 10,
  //         writer: Writer(
  //           id: 1,
  //           nickname: '데이비드 베컴',
  //           imagePath:
  //               'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
  //         ),
  //         commentList: CommentList(
  //             content: "댓글",
  //             id: 1,
  //             writer: Writer(
  //               id: 1,
  //               nickname: '데이비드 베컴',
  //               imagePath:
  //                   'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
  //             ),
  //             likes: 100,
  //             recommentList: RecommentList(
  //                 content: "대댓글",
  //                 id: 1,
  //                 writer: Writer(
  //                   id: 1,
  //                   nickname: '팡무',
  //                   imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
  //                 ),
  //                 likes: 50))),
  //     Article(
  //         boardId: 3,
  //         postId: 4,
  //         title: '코틀린을 좋아해요 반갑습니다',
  //         content:
  //             '안녕하세요. 반갑습니다. 저는 코틀린을 좋아합니다. 코틀린을 좋아하는 사람들과 함께 코틀린을 공부하고 싶습니다. 같이 공부하실 분은 연락주세요.',
  //         hashTag: ['Kotlin'],
  //         createTime: DateTime.now().toIso8601String(),
  //         likes: 100,
  //         comments: 20,
  //         writer: Writer(
  //           id: 1,
  //           nickname: '팡무',
  //           imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
  //         ),
  //         commentList: CommentList(
  //             content: "댓글",
  //             id: 1,
  //             writer: Writer(
  //               id: 1,
  //               nickname: '데이비드 베컴',
  //               imagePath:
  //                   'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
  //             ),
  //             likes: 100,
  //             recommentList: RecommentList(
  //                 content: "대댓글",
  //                 id: 1,
  //                 writer: Writer(
  //                   id: 1,
  //                   nickname: '팡무',
  //                   imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
  //                 ),
  //                 likes: 50))),
  //     Article(
  //         boardId: 3,
  //         postId: 4,
  //         title: '코틀린을 좋아해요 반갑습니다',
  //         content:
  //             '안녕하세요. 반갑습니다. 저는 코틀린을 좋아합니다. 코틀린을 좋아하는 사람들과 함께 코틀린을 공부하고 싶습니다. 같이 공부하실 분은 연락주세요.',
  //         hashTag: ['Kotlin'],
  //         createTime: DateTime.now().toIso8601String(),
  //         likes: 100,
  //         comments: 20,
  //         writer: Writer(
  //           id: 1,
  //           nickname: '팡무',
  //           imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
  //         ),
  //         commentList: CommentList(
  //             content: "댓글",
  //             id: 1,
  //             writer: Writer(
  //               id: 1,
  //               nickname: '데이비드 베컴',
  //               imagePath:
  //                   'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
  //             ),
  //             likes: 100,
  //             recommentList: RecommentList(
  //                 content: "대댓글",
  //                 id: 1,
  //                 writer: Writer(
  //                   id: 1,
  //                   nickname: '팡무',
  //                   imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
  //                 ),
  //                 likes: 50))),
  //     Article(
  //         boardId: 3,
  //         postId: 4,
  //         title: '코틀린을 좋아해요 반갑습니다',
  //         content:
  //             '안녕하세요. 반갑습니다. 저는 코틀린을 좋아합니다. 코틀린을 좋아하는 사람들과 함께 코틀린을 공부하고 싶습니다. 같이 공부하실 분은 연락주세요.',
  //         hashTag: ['Kotlin'],
  //         createTime: DateTime.now().toIso8601String(),
  //         likes: 100,
  //         comments: 20,
  //         writer: Writer(
  //           id: 1,
  //           nickname: '팡무',
  //           imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
  //         ),
  //         commentList: CommentList(
  //             content: "댓글",
  //             id: 1,
  //             writer: Writer(
  //               id: 1,
  //               nickname: '데이비드 베컴',
  //               imagePath:
  //                   'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
  //             ),
  //             likes: 100,
  //             recommentList: RecommentList(
  //                 content: "대댓글",
  //                 id: 1,
  //                 writer: Writer(
  //                   id: 1,
  //                   nickname: '팡무',
  //                   imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
  //                 ),
  //                 likes: 50))),
  //     Article(
  //         boardId: 3,
  //         postId: 4,
  //         title: '코틀린을 좋아해요 반갑습니다',
  //         content:
  //             '안녕하세요. 반갑습니다. 저는 코틀린을 좋아합니다. 코틀린을 좋아하는 사람들과 함께 코틀린을 공부하고 싶습니다. 같이 공부하실 분은 연락주세요.',
  //         hashTag: ['Kotlin'],
  //         createTime: DateTime.now().toIso8601String(),
  //         likes: 100,
  //         comments: 20,
  //         writer: Writer(
  //           id: 1,
  //           nickname: '팡무',
  //           imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
  //         ),
  //         commentList: List<Comment>(
  //             content: "댓글",
  //             id: 1,
  //             writer: Writer(
  //               id: 1,
  //               nickname: '데이비드 베컴',
  //               imagePath:
  //                   'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
  //             ),
  //             likes: 100,
  //             recommentList: RecommentList(
  //                 content: "대댓글",
  //                 id: 1,
  //                 writer: Writer(
  //                   id: 1,
  //                   nickname: '팡무',
  //                   imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
  //                 ),
  //                 likes: 50))),
  //     Article(
  //         boardId: 3,
  //         postId: 5,
  //         title: 'StateFlow와 SharedFlow의 차이는 무엇일까요?',
  //         content:
  //             'flow를 사용한다는 것은 알겠지만 StateFlow와 SharedFlow의 차이점을 모르겠습니다. 둘의 차이점을 알려주세요.',
  //         hashTag: ['Kotlin', 'Flow'],
  //         createTime: DateTime.now().toIso8601String(),
  //         likes: 100,
  //         comments: 20,
  //         writer: Writer(
  //           id: 1,
  //           nickname: '팡무',
  //           imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
  //         ),
  //         commentList: CommentList(
  //             content: "댓글",
  //             id: 1,
  //             writer: Writer(
  //               id: 1,
  //               nickname: '데이비드 베컴',
  //               imagePath:
  //                   'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
  //             ),
  //             likes: 100,
  //             recommentList: RecommentList(
  //                 content: "대댓글",
  //                 id: 1,
  //                 writer: Writer(
  //                   id: 1,
  //                   nickname: '팡무',
  //                   imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
  //                 ),
  //                 likes: 50))),
  //     Article(
  //         boardId: 3,
  //         postId: 6,
  //         title: 'Stream이 무엇인가요?',
  //         content: '자바 스트림이 무엇인가요?',
  //         hashTag: ['Java'],
  //         createTime: DateTime.now().toIso8601String(),
  //         likes: 100,
  //         comments: 20,
  //         writer: Writer(
  //           id: 1,
  //           nickname: '팡무',
  //           imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
  //         ),
  //         commentList: CommentList(
  //             content: "댓글",
  //             id: 1,
  //             writer: Writer(
  //               id: 1,
  //               nickname: '데이비드 베컴',
  //               imagePath:
  //                   'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
  //             ),
  //             likes: 100,
  //             recommentList: RecommentList(
  //                 content: "대댓글",
  //                 id: 1,
  //                 writer: Writer(
  //                   id: 1,
  //                   nickname: '팡무',
  //                   imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
  //                 ),
  //                 likes: 50)))
  //   ]);
  //   return response;
  // }

  Future<ViewResponse> dummyView(int postId) async {
    return ViewResponse.fromJson({
      "code": 200,
      "message": "게시글 상세보기 전송 완료",
      "count": 1,
      "data": {
        "boardId": 1,
        "postId": 1,
        "title": "StateFlow와 SharedFlow의 차이는 무엇일까요?",
        "content":
            "flow를 사용한다는 것은 알겠지만 StateFlow와 SharedFlow의 차이점을 모르겠습니다. 둘의 차이점을 알려주세요.",
        "createTime": "2023-07-06 07:45:31.997349",
        "hashTag": ["python", "Java"],
        "writer": {
          "id": 1,
          "nickname": "kim",
          "imagePath": "https://haeyum.dev/pangmoo/profile.jpeg"
        }
      }
    });
  }

// Future<SearchResponse> dummySearch(
//     int id, String? hashTag, String content) async {
//   late SearchResponse response;
//
//   switch (id) {
//     case 1:
//       response = SearchResponse(
//         0,
//         'success',
//         count: 0,
//         tagRank: [],
//         data: [
//           Article(
//               boardId: 1,
//               postId: 1,
//               title: '안녕하세요',
//               content: '반가워요 처음 가입했어요',
//               hashTag: [],
//               createTime: DateTime.now().toString(),
//               likes: 100,
//               comments: 20,
//               writer: Writer(
//                 id: 1,
//                 nickname: '팡무',
//                 imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
//               ),
//               commentList: CommentList(
//                   content: "댓글",
//                   id: 1,
//                   writer: Writer(
//                     id: 1,
//                     nickname: '데이비드 베컴',
//                     imagePath:
//                         'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
//                   ),
//                   likes: 100,
//                   recommentList: RecommentList(
//                       content: "대댓글",
//                       id: 1,
//                       writer: Writer(
//                         id: 1,
//                         nickname: '팡무',
//                         imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
//                       ),
//                       likes: 50)))
//         ],
//       );
//       break;
//     case 2:
//       response = SearchResponse(0, 'success', count: 2, tagRank: [], data: [
//         Article(
//             boardId: 2,
//             postId: 2,
//             title: '안녕 친구들',
//             content: '우리 대학교에도 코틀린 좋아하는 사람 있나',
//             hashTag: [],
//             createTime: DateTime.now().toIso8601String(),
//             likes: 100,
//             comments: 25,
//             writer: Writer(
//               id: 1,
//               nickname: '데이비드 베컴',
//               imagePath:
//                   'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
//             ),
//             commentList: CommentList(
//                 content: "댓글",
//                 id: 1,
//                 writer: Writer(
//                   id: 1,
//                   nickname: '데이비드 베컴',
//                   imagePath:
//                       'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
//                 ),
//                 likes: 100,
//                 recommentList: RecommentList(
//                     content: "대댓글",
//                     id: 1,
//                     writer: Writer(
//                       id: 1,
//                       nickname: '팡무',
//                       imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
//                     ),
//                     likes: 50))),
//         Article(
//             boardId: 2,
//             postId: 3,
//             title: '교내 코틀린 스터디 만들 사람?',
//             content: '나 코틀린 공부할꺼임 같이하자 ㄱㄱ',
//             hashTag: [],
//             createTime: DateTime.now().toIso8601String(),
//             likes: 100,
//             comments: 5,
//             writer: Writer(
//               id: 1,
//               nickname: '데이비드 베컴',
//               imagePath:
//                   'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
//             ),
//             commentList: CommentList(
//                 content: "댓글",
//                 id: 1,
//                 writer: Writer(
//                   id: 1,
//                   nickname: '데이비드 베컴',
//                   imagePath:
//                       'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
//                 ),
//                 likes: 100,
//                 recommentList: RecommentList(
//                     content: "대댓글",
//                     id: 1,
//                     writer: Writer(
//                       id: 1,
//                       nickname: '팡무',
//                       imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
//                     ),
//                     likes: 50)))
//       ]);
//       break;
//     case 3:
//       response = SearchResponse(0, 'success', count: 2, tagRank: [
//         'Kotlin',
//         'Java',
//         'PHP'
//       ], data: [
//         Article(
//             boardId: 3,
//             postId: 4,
//             title: '코틀린을 좋아해요 반갑습니다',
//             content:
//                 '안녕하세요. 반갑습니다. 저는 코틀린을 좋아합니다. 코틀린을 좋아하는 사람들과 함께 코틀린을 공부하고 싶습니다. 같이 공부하실 분은 연락주세요.',
//             hashTag: ['Kotlin'],
//             createTime: DateTime.now().toIso8601String(),
//             likes: 10,
//             comments: 20,
//             writer: Writer(
//               id: 1,
//               nickname: '팡무',
//               imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
//             ),
//             commentList: CommentList(
//                 content: "댓글",
//                 id: 1,
//                 writer: Writer(
//                   id: 1,
//                   nickname: '데이비드 베컴',
//                   imagePath:
//                       'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
//                 ),
//                 likes: 100,
//                 recommentList: RecommentList(
//                     content: "대댓글",
//                     id: 1,
//                     writer: Writer(
//                       id: 1,
//                       nickname: '팡무',
//                       imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
//                     ),
//                     likes: 50))),
//         Article(
//             boardId: 3,
//             postId: 4,
//             title: '코틀린을 좋아해요 반갑습니다',
//             content:
//                 '안녕하세요. 반갑습니다. 저는 코틀린을 좋아합니다. 코틀린을 좋아하는 사람들과 함께 코틀린을 공부하고 싶습니다. 같이 공부하실 분은 연락주세요.',
//             hashTag: ['Kotlin'],
//             createTime: DateTime.now().toIso8601String(),
//             likes: 103,
//             comments: 21,
//             writer: Writer(
//               id: 1,
//               nickname: '팡무',
//               imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
//             ),
//             commentList: CommentList(
//                 content: "댓글",
//                 id: 1,
//                 writer: Writer(
//                   id: 1,
//                   nickname: '데이비드 베컴',
//                   imagePath:
//                       'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
//                 ),
//                 likes: 100,
//                 recommentList: RecommentList(
//                     content: "대댓글",
//                     id: 1,
//                     writer: Writer(
//                       id: 1,
//                       nickname: '팡무',
//                       imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
//                     ),
//                     likes: 50))),
//         Article(
//             boardId: 3,
//             postId: 4,
//             title: '코틀린을 좋아해요 반갑습니다',
//             content:
//                 '안녕하세요. 반갑습니다. 저는 코틀린을 좋아합니다. 코틀린을 좋아하는 사람들과 함께 코틀린을 공부하고 싶습니다. 같이 공부하실 분은 연락주세요.',
//             hashTag: ['Kotlin'],
//             createTime: DateTime.now().toIso8601String(),
//             likes: 1060,
//             comments: 3,
//             writer: Writer(
//               id: 1,
//               nickname: '팡무',
//               imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
//             ),
//             commentList: CommentList(
//                 content: "댓글",
//                 id: 1,
//                 writer: Writer(
//                   id: 1,
//                   nickname: '데이비드 베컴',
//                   imagePath:
//                       'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
//                 ),
//                 likes: 100,
//                 recommentList: RecommentList(
//                     content: "대댓글",
//                     id: 1,
//                     writer: Writer(
//                       id: 1,
//                       nickname: '팡무',
//                       imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
//                     ),
//                     likes: 50))),
//         Article(
//             boardId: 3,
//             postId: 4,
//             title: '코틀린을 좋아해요 반갑습니다',
//             content:
//                 '안녕하세요. 반갑습니다. 저는 코틀린을 좋아합니다. 코틀린을 좋아하는 사람들과 함께 코틀린을 공부하고 싶습니다. 같이 공부하실 분은 연락주세요.',
//             hashTag: ['Kotlin'],
//             createTime: DateTime.now().toIso8601String(),
//             likes: 8,
//             comments: 28,
//             writer: Writer(
//               id: 1,
//               nickname: '팡무',
//               imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
//             ),
//             commentList: CommentList(
//                 content: "댓글",
//                 id: 1,
//                 writer: Writer(
//                   id: 1,
//                   nickname: '데이비드 베컴',
//                   imagePath:
//                       'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
//                 ),
//                 likes: 100,
//                 recommentList: RecommentList(
//                     content: "대댓글",
//                     id: 1,
//                     writer: Writer(
//                       id: 1,
//                       nickname: '팡무',
//                       imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
//                     ),
//                     likes: 50))),
//         Article(
//             boardId: 3,
//             postId: 5,
//             title: 'StateFlow와 SharedFlow의 차이는 무엇일까요?',
//             content:
//                 'flow를 사용한다는 것은 알겠지만 StateFlow와 SharedFlow의 차이점을 모르겠습니다. 둘의 차이점을 알려주세요.',
//             hashTag: ['Kotlin', 'Flow'],
//             createTime: DateTime.now().toIso8601String(),
//             likes: 10,
//             comments: 1,
//             writer: Writer(
//               id: 1,
//               nickname: '팡무',
//               imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
//             ),
//             commentList: CommentList(
//                 content: "댓글",
//                 id: 1,
//                 writer: Writer(
//                   id: 1,
//                   nickname: '데이비드 베컴',
//                   imagePath:
//                       'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
//                 ),
//                 likes: 100,
//                 recommentList: RecommentList(
//                     content: "대댓글",
//                     id: 1,
//                     writer: Writer(
//                       id: 1,
//                       nickname: '팡무',
//                       imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
//                     ),
//                     likes: 50))),
//         Article(
//             boardId: 3,
//             postId: 6,
//             title: 'Stream이 무엇인가요?',
//             content: '자바 스트림이 무엇인가요?',
//             hashTag: ['Java'],
//             createTime: DateTime.now().toIso8601String(),
//             likes: 30,
//             comments: 2,
//             writer: Writer(
//               id: 1,
//               nickname: '팡무',
//               imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
//             ),
//             commentList: CommentList(
//                 content: "댓글",
//                 id: 1,
//                 writer: Writer(
//                   id: 1,
//                   nickname: '데이비드 베컴',
//                   imagePath:
//                       'https://img.seoul.co.kr/img/upload/2018/09/02/SSI_20180902182608_O2.jpg',
//                 ),
//                 likes: 100,
//                 recommentList: RecommentList(
//                     content: "대댓글",
//                     id: 1,
//                     writer: Writer(
//                       id: 1,
//                       nickname: '팡무',
//                       imagePath: 'https://haeyum.dev/pangmoo/profile.jpeg',
//                     ),
//                     likes: 50)))
//       ]);
//       break;
//
//     case 4:
//       response =
//           SearchResponse(0, 'success', count: 2, tagRank: [], data: []);
//     case 5:
//       response =
//           SearchResponse(0, 'success', count: 2, tagRank: [], data: []);
//     default:
//       break;
//   }
//
//   return response;
// }
}
