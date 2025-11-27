import 'package:alumni_developer/data/model/team/create/team_create_request.dart';
import 'package:alumni_developer/data/model/team/edit/team_edit_request.dart';
import 'package:alumni_developer/data/remote/app_get_connect.dart';
import 'package:alumni_developer/log_helper.dart';

import '../model/base_response.dart';
import '../model/team/all/team_all_response.dart';

class TeamRepository extends AppGetConnect {
  static final TeamRepository _teamRepository = TeamRepository._internal();

  factory TeamRepository() {
    return _teamRepository;
  }

  TeamRepository._internal();

  Future<BaseResponse> createTeam(
      int contestId, TeamCreateRequest request) async {
    final response = await post('/team/$contestId', request.toJson());
    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> join(int teamId) async {
    final response = await post('/team/member/$teamId', null);
    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> cancel(int teamId) async {
    final response = await post('/team/member/cancel/$teamId', null);
    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> approve(int teamId, List<int> memberList) async {
    final response =
        await post('/team/approve/$teamId', {'memberList': memberList});
    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> close(int teamId) async {
    final response = await post('/team/closed/$teamId', null);
    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> kick(int teamId, int memberId) async {
    final response = await post('/team/cancel/$teamId', {'memberId': memberId});
    return BaseResponse.fromJson(response.body);
  }

  Future<TeamAllResponse> fetchAll(int teamId) async {
    final response = await get('/team/member/all/$teamId');
    LogHelper.print(response.bodyString);
    return TeamAllResponse.fromJson(response.body);
  }

  Future<BaseResponse> edit(TeamEditRequest request) async {
    final response = await put('/team', request.toJson());
    return BaseResponse.fromJson(response.body);
  }

  Future<BaseResponse> deleteTeam() async {
    final response = await delete('/team');
    return BaseResponse.fromJson(response.body);
  }
}
