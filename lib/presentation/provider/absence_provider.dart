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
  List<Absences> absences = [];

  @override
  Future<List<Absences>> build() {
    MembersRepository membersRepository = ref.read(membersRepositoryProvider);
    AbsenceRepository absenceRepository = ref.read(absenceRepositoryProvider);

    loadMembers(membersRepository);
    loadAbsences(absenceRepository);
    return Future.value(absences);
  }

  int _currentPage = 1;
  bool _isLoadingMore = false;
  bool _hasMoreData = true;

  bool get hasMoreData => _hasMoreData;
  bool get isLoadingMore => _isLoadingMore;

  List<Members> _members = [];

  AbsenceType? _typeFilter;
  DateRangeFilter _dateFilter = DateRangeFilter.allTime;

  AbsenceType? get typeFilter => _typeFilter;
  DateRangeFilter get dateFilter => _dateFilter;

  Future<void> loadMembers(MembersRepository membersRepository) async {
    try {
      _members = await membersRepository.getMembers();
    } catch (e, st) {
      // unable to get members
    }
  }

  Future<void> loadAbsences(AbsenceRepository absenceRepository) async {
    try {
      state = const AsyncLoading();
      //_currentPage = page;

      final result = await absenceRepository.getAbsences(page: _currentPage);
      _hasMoreData = result.length == 10;

      _updateAbsenceMemberName(result);

      state = AsyncData(result);
    } catch (e, st) {
      //state = AsyncError(e, st);
    }
  }

  Future<void> loadMore() async {
    if (_isLoadingMore || !_hasMoreData) return;

    try {
      _isLoadingMore = true;
      _currentPage++;
      AbsenceRepository absenceRepository = ref.read(absenceRepositoryProvider);
      final result = await absenceRepository.getAbsences(page: _currentPage);
      _hasMoreData = result.length == 10;

      state = state.whenData((existing) => [...existing, ...result]);
    } catch (e) {
      // Optional: store error state for load more
    }

    _isLoadingMore = false;
  }

  List<Absences> _updateAbsenceMemberName(List<Absences> absencesResponse) {
    // Create a quick lookup map for addresses by id
    final membersMap = {
      for (var member in _members) member.userId: member.name,
    };

    // Compare and assign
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

    // Absence type filter
    if (_typeFilter != null) {
      filtered = filtered.where((a) => a.type == _typeFilter!).toList();
    }

    // Date filter
    final now = DateTime.now();
    DateTime cutoff;
    switch (_dateFilter) {
      case DateRangeFilter.lastMonth:
        cutoff = DateTime(now.year, now.month - 1, now.day);
        filtered = filtered.where((a) => a.startDate.isAfter(cutoff)).toList();
        break;
      case DateRangeFilter.last3Months:
        cutoff = DateTime(now.year, now.month - 3, now.day);
        filtered = filtered.where((a) => a.startDate.isAfter(cutoff)).toList();
        break;
      case DateRangeFilter.allTime:
        break;
    }

    state = AsyncData(filtered);
  }
}
