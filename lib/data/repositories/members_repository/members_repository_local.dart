import 'package:absence_manager/data/repositories/members_repository/members_repository.dart';
import 'package:absence_manager/data/service/api_client.dart';
import 'package:absence_manager/domain/models/members.dart';

// local data source
// reads data from json file in assets folder
class MembersRepositoryLocal implements MembersRepository {
  MembersRepositoryLocal({required ApiClient localDataService})
    : _localDataService = localDataService;

  final ApiClient _localDataService;
  @override
  Future<List<Members>> getMembers() async {
    final members = await _localDataService.getMembers();

    return members;
  }
}
