import 'package:absence_manager/data/repositories/absence_repository/absence_repository.dart';
import 'package:absence_manager/data/service/api_client_remote.dart';
import 'package:absence_manager/domain/models/absences.dart';

// remote data source
class AbsenceRepositoryRemote implements AbsenceRepository {
  final RemoteApiClient _apiClient;

  AbsenceRepositoryRemote({required RemoteApiClient apiClient})
    : _apiClient = apiClient;

  @override
  Future<(List<Absences>, int)> getAbsences({int page = 1, int limit = 10}) {
    // TODO: implement getMembers
    throw UnimplementedError();
  }
}
