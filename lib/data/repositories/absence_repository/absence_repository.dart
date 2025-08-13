import 'package:absence_manager/domain/models/absences.dart';

abstract class AbsenceRepository {
  Future<List<Absences>> getAbsences({int page = 1, int limit = 10});
}
