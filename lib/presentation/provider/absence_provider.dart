// Implement a StateNotifier Provider

import 'package:absence_manager/data/repositories/absence_repository/absence_repository.dart';
import 'package:absence_manager/data/repositories/members_repository/members_repository.dart';
import 'package:absence_manager/domain/models/absences.dart';
import 'package:absence_manager/domain/models/members.dart';
import 'package:absence_manager/main.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'absence_provider.g.dart';

enum DateRangeFilter { lastMonth, last3Months, allTime }

@riverpod
class AbsenceNotifier extends _$AbsenceNotifier {
  List<Absences> absences = []; // original raw data
  List<Absences> filteredAbsences = []; // filtered data

  @override
  Future<List<Absences>> build() async {
    try {
      //using local provider for now
      //add flavours and override ProviderScope to load local or remote provider
      MembersRepository membersRepository = ref.read(membersRepositoryProvider);
      AbsenceRepository absenceRepository = ref.read(absenceRepositoryProvider);

      await loadMembers(membersRepository);
      await loadAbsences(absenceRepository);
      return filteredAbsences;
    } catch (e) {
      rethrow;
    }
  }

  int _currentPage = 1;
  bool _isLoadingMore = false;
  bool _hasMoreData = true;

  bool get hasMoreData => _hasMoreData;
  bool get isLoadingMore => _isLoadingMore;

  List<Members> _members = [];

  int _totalCount = 0;
  int get totalCount => _totalCount;

  AbsenceType? _typeFilter;
  DateRangeFilter _dateFilter = DateRangeFilter.allTime;

  AbsenceType? get typeFilter => _typeFilter;
  DateRangeFilter get dateFilter => _dateFilter;

  Future<void> loadMembers(MembersRepository membersRepository) async {
    try {
      _members = await membersRepository.getMembers();
    } catch (e) {
      // unable to get members
    }
  }

  Future<void> loadAbsences(AbsenceRepository absenceRepository) async {
    try {
      state = const AsyncLoading();

      final (List<Absences> response, int totalCount) = await absenceRepository
          .getAbsences(page: _currentPage);

      _totalCount = totalCount;
      _hasMoreData = response.length == 10;

      _updateAbsenceMemberName(response);
      absences = response;
      _applyFilters();
    } catch (e, st) {
      state = AsyncError(e, st);
      rethrow;
    }
  }

  Future<void> loadMore() async {
    if (_isLoadingMore || !_hasMoreData) return;

    try {
      _isLoadingMore = true;
      forceRebuild();

      _currentPage++;
      AbsenceRepository absenceRepository = ref.read(absenceRepositoryProvider);
      final (List<Absences> response, int totalCount) = await absenceRepository
          .getAbsences(page: _currentPage);

      _hasMoreData = response.length == 10;
      _updateAbsenceMemberName(response);
      absences = [...absences, ...response];
      _applyFilters();
    } catch (e) {
      // Optional: store error state for load more
    }

    _isLoadingMore = false;
    forceRebuild();
  }

  List<Absences> _updateAbsenceMemberName(List<Absences> absencesResponse) {
    //Create a quick lookup map for addresses by id
    final membersMap = {
      for (var member in _members) member.userId: member.name,
    };

    //Compare and assign
    for (var i = 0; i < absencesResponse.length; i++) {
      if (membersMap.containsKey(absencesResponse[i].userId)) {
        absencesResponse[i].memberName =
            membersMap[absencesResponse[i].userId] ?? '';
      }
    }

    return absencesResponse;
  }

  void setTypeFilter(AbsenceType? type) {
    _typeFilter = type;
    _applyFilters();
  }

  void setDateFilter(DateRangeFilter filter) {
    _dateFilter = filter;
    _applyFilters();
  }

  void _applyFilters() {
    var filtered = List<Absences>.from(absences);

    //Type filter
    if (_typeFilter != null) {
      filtered = filtered.where((a) => a.type == _typeFilter!).toList();
    }

    //Date filter
    final now = DateTime.now();
    DateTime? cutoff;
    switch (_dateFilter) {
      case DateRangeFilter.lastMonth:
        cutoff = now.subtract(const Duration(days: 30));
        break;
      case DateRangeFilter.last3Months:
        cutoff = now.subtract(const Duration(days: 90));
        break;
      case DateRangeFilter.allTime:
        cutoff = null;
        break;
    }
    if (cutoff != null) {
      filtered = filtered.where((a) => a.startDate.isAfter(cutoff!)).toList();
    }

    filteredAbsences = filtered;
    state = AsyncData(filteredAbsences);
  }

  forceRebuild() {
    // Force rebuild so UI sees isLoadingMore change
    // need to handle this state in a cleaner way
    state = state.whenData((existing) => [...existing]);
  }
}
