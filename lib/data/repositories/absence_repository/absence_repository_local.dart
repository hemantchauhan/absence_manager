import 'package:absence_manager/data/repositories/absence_repository/absence_repository.dart';
import 'package:absence_manager/data/service/api_client.dart';
import 'package:absence_manager/domain/models/absences.dart';

// local data source
// reads data from json file in assets folder
class AbsenceRepositoryLocal implements AbsenceRepository {
  AbsenceRepositoryLocal({required ApiClient localDataService})
    : _localDataService = localDataService;

  final ApiClient _localDataService;

  @override
  Future<(List<Absences>, int totalCount)> getAbsences({
    int page = 1,
    int limit = 10,
  }) async {
    await Future.delayed(const Duration(seconds: 2)); // Simulated API delay

    final absences = await _localDataService.getAbsences();
    final startIndex = (page - 1) * limit;
    final endIndex = startIndex + limit;
    return (
      absences.sublist(
        startIndex,
        endIndex > absences.length ? absences.length : endIndex,
      ),
      absences.length,
    );
  }
}
