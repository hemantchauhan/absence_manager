import 'package:absence_manager/domain/models/members.dart';

abstract class MembersRepository {
  Future<List<Members>> getMembers();
}
