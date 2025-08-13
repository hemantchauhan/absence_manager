import 'package:absence_manager/data/repositories/absence_repository/absence_repository.dart';
import 'package:absence_manager/domain/models/absences.dart';

// local data source
// reads data from json file in assets folder
class AbsenceRepositoryLocal implements AbsenceRepository {
  @override
  Future<List<Absences>> getAbsences({int page = 1, int limit = 10}) {
    // TODO: implement getAbsences
    throw UnimplementedError();
  }
}
