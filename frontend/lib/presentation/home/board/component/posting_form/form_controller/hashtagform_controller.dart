import 'package:alumni_developer/log_helper.dart';
import 'package:get/get.dart';

import '../../../../../../data/model/tag/tag_repository.dart';

class HashtagFormController extends GetxController {
  RxList<String> enteredHashtags = <String>[].obs;
  List<String> hashtagList = <String>[];

  @override
  void onInit() {
    super.onInit();
    receiveTags(); //서버한테서 리스트 받아옴
  }

  //태그 받아서 List<String>타입으로 변환 후 controller가 가진 변수에 옮겨줌
  Future<void> receiveTags() async {
    final hashtagList = (await TagRepository().all()).data;
    this.hashtagList = hashtagList.map((e) => e.name).toList();
  }

  void setEnterdHashtags(int index) {
    if (enteredHashtags.length < 5) {
      //해시태그 5개까지만 가능
      enteredHashtags.add(hashtagList[index]);
    }
    print(enteredHashtags); //널러블이라서 debugPrint로 출력 못한다함
  }

  void removeHashtag(String hashtag) {
    enteredHashtags.remove(hashtag);
  }
}
