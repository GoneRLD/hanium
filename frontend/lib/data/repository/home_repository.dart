import 'package:alumni_developer/data/model/home/home_response.dart';
import 'package:alumni_developer/data/remote/app_get_connect.dart';

class HomeRepository extends AppGetConnect {
  Future<HomeResponse> fetch() async {
    final response = await get('/home');
    return HomeResponse.fromJson(response.body);
  }
}
