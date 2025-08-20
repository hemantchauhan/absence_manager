import 'package:absence_manager/data/repositories/members_repository/members_repository.dart';
import 'package:absence_manager/data/service/api_client_remote.dart';
import 'package:absence_manager/domain/models/members.dart';

// remote data source
class MembersRepositoryRemote implements MembersRepository {
  final RemoteApiClient _apiClient;

  MembersRepositoryRemote({required RemoteApiClient apiClient})
    : _apiClient = apiClient;

  @override
  Future<List<Members>> getMembers() {
    // TODO: implement getMembers
    throw UnimplementedError();
  }
}
