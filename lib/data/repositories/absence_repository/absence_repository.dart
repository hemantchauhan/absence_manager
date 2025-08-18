import 'package:absence_manager/domain/models/absences.dart';

abstract class AbsenceRepository {
  Future<(List<Absences>, int totalCount)> getAbsences({
    int page = 1,
    int limit = 10,
  });
}
