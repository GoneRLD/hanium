import 'package:alumni_developer/colors.dart';
import 'package:alumni_developer/data/model/post/view/view_response.dart';
import 'package:alumni_developer/presentation/components/hashtag_chip.dart';
import 'package:alumni_developer/presentation/home/board/search/article_search_page.dart';
import 'package:alumni_developer/presentation/home/board/view/commentview.dart';
import 'package:alumni_developer/presentation/home/board/view/input_comment.dart';
import 'package:alumni_developer/presentation/home/board/view/view_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletons/skeletons.dart';

import '../edit/edit_page.dart';

class ViewPage extends StatelessWidget {
  const ViewPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ViewController controller =
        Get.put(ViewController(), tag: Get.arguments['postId'].toString());

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ObxValue(
                (response) => _buildHeader(
                      response.value?.data.writer.imagePath,
                      response.value?.data.writer.nickname ?? '-',
                      onProfile: () {
                        Get.showSnackbar(
                          const GetSnackBar(
                            message: "TODO: 스프린트5: 프로필 페이지",
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      onEdit: () {
                        final (title, content) = (
                          response.value?.data.title,
                          response.value?.data.content
                        );

                        if (title != null && content != null) {
                          Future.delayed(
                            Duration.zero,
                            () => Get.to(
                              () => EditPage(),
                              arguments: {
                                'title': title,
                                'content': content,
                                'postId': controller.postId
                              },
                            ),
                          );
                        }
                      },
                      onRemove: () {
                        Future.delayed(const Duration(), () {
                          Get.dialog(
                            AlertDialog(
                              title: const Text('삭제하시겠습니까?'),
                              actions: [
                                TextButton(
                                    onPressed: Get.back,
                                    child: const Text('취소')),
                                TextButton(
                                    onPressed: controller.deletePost,
                                    child: const Text('확인')),
                              ],
                            ),
                          );
                        });
                      },
                    ),
                controller.viewResponse),
            Obx(
              () => _buildContent(controller.viewResponse.value, (hashtag) {
                Get.to(
                  () => const ArticleSearchPage(),
                  arguments: {
                    'boardType': controller.boardType,
                    'postId': controller.postId,
                    'hashtag': hashtag,
                  },
                  preventDuplicates: false,
                );
              }),
            ),
            // ObxValue((p0) => null, controller.viewResponse),
            Expanded(
              child: Obx(
                () => CommentView(
                  focusNode: controller.focusNode,
                  commentList:
                      controller.viewResponse.value?.data.commentList ?? [],
                  commentIsLiked: controller.commentIsLiked,
                  liked: controller.liked,
                  commentLiked: controller.commentLiked,
                  recommentLiked: controller.recommentLiked,
                  deleteRecomment: controller.deleteRecomment,
                ),
              ),
            ),
            InputComment(id: controller.postId),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(ViewResponse? viewResponse, Function(String) onSearch) {
    // TODO 지원님 파트: 좋아요 기능 구현
    final testLikeCount = 15.obs;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Skeleton(
                  isLoading: viewResponse == null,
                  skeleton: const SkeletonLine(
                    style: SkeletonLineStyle(height: 28),
                  ),
                  child: Text(
                    viewResponse?.data.title ?? 'ERROR',
                    style: const TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.w600),
                    textAlign: TextAlign.start,
                  )),
              const SizedBox(height: 8),
              Skeleton(
                isLoading: viewResponse == null,
                skeleton: const SkeletonLine(
                  style: SkeletonLineStyle(height: 100),
                ),
                child: Text(
                  viewResponse?.data.content ?? 'ERROR',
                  style: const TextStyle(color: Colors.black, fontSize: 16),
                ),
              ),
              const SizedBox(height: 16),
              Skeleton(
                  isLoading: viewResponse == null,
                  skeleton: const SkeletonLine(
                    style: SkeletonLineStyle(height: 32),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 36,
                          child: ListView.builder(
                            itemBuilder: (context, index) {
                              return Row(children: [
                                hashTagChip(
                                  viewResponse?.data.hashTag?[index] ?? '',
                                  (keyword) {
                                    onSearch(keyword);
                                  },
                                ),
                                if (index !=
                                    (viewResponse?.data.hashTag?.length ?? 0))
                                  const SizedBox(width: 12)
                              ]);
                            },
                            itemCount: viewResponse?.data.hashTag?.length ?? 0,
                            scrollDirection: Axis.horizontal,
                          ),
                        ),
                      ),
                      InkWell(
                          onTap: () {
                            testLikeCount.value =
                                testLikeCount.value == 15 ? 16 : 15;
                          },
                          child: ObxValue(
                              (testLikeCount) => (Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Icon(
                                          testLikeCount.value == 15
                                              ? Icons.favorite_border
                                              : Icons.favorite,
                                          color: testLikeCount.value == 15
                                              ? Colors.black
                                              : mainColor,
                                          size: 20),
                                      const SizedBox(width: 4),
                                      Text(
                                        testLikeCount.value.toString(),
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      )
                                    ],
                                  )),
                              testLikeCount))
                    ],
                  )),
            ],
          ),
        ),
        const Divider(thickness: 1, color: Color(0xFF979797))
      ],
    );
  }

  Widget _buildHeader(
    String? imagePath,
    String nickname, {
    required Function() onProfile,
    required Function() onEdit,
    required Function() onRemove,
  }) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: const Icon(Icons.arrow_back),
                  ),
                  GestureDetector(
                    onTap: onProfile,
                    child: Row(
                      children: [
                        if (imagePath != null)
                          CircleAvatar(
                            radius: 12,
                            backgroundImage: NetworkImage(imagePath),
                          )
                        else
                          const CircleAvatar(
                            radius: 12,
                            foregroundColor: Colors.white,
                            backgroundColor: mainColor,
                            child: Icon(Icons.person),
                          ),
                        const SizedBox(width: 12),
                        Text(
                          nickname,
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w500),
                          strutStyle: const StrutStyle(height: 1.4),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            PopupMenuButton(
              itemBuilder: (context) {
                return [
                  PopupMenuItem(
                    child: const Text('수정'),
                    onTap: onEdit,
                  ),
                  PopupMenuItem(
                    child: const Text('삭제'),
                    onTap: onRemove,
                  ),
                ];
              },
            ),
          ],
        ),
        const Divider(),
      ],
    );
  }
}
