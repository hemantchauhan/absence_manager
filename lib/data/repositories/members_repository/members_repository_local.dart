import 'package:absence_manager/data/repositories/members_repository/members_repository.dart';
import 'package:absence_manager/domain/models/members.dart';

// local data source
// reads data from json file in assets folder
class MembersRepositoryLocal implements MembersRepository {
  @override
  Future<List<Members>> getMembers() {
    // TODO: implement getMembers
    throw UnimplementedError();
  }
}
