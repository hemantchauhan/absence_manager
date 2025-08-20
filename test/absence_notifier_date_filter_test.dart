// test/absence_notifier_date_filters_test.dart
import 'package:absence_manager/domain/models/absences.dart';
import 'package:absence_manager/presentation/provider/absence_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

// 1) Test subclass: don't fetch in build()
class TestAbsenceNotifier extends AbsenceNotifier {
  TestAbsenceNotifier();

  @override
  Future<List<Absences>> build() async {
    // Skip repo calls entirely for these tests
    return <Absences>[];
  }
}

void main() {
  late ProviderContainer container;
  late TestAbsenceNotifier notifier;

  tearDown(() {
    container.dispose();
  });

  setUp(() {
    container = ProviderContainer(
      overrides: [
        absenceNotifierProvider.overrideWith(() => TestAbsenceNotifier()),
      ],
    );
    notifier =
        container.read(absenceNotifierProvider.notifier) as TestAbsenceNotifier;
  });

  tearDown(() {
    container.dispose();
  });

  group('AbsenceNotifier Date Filters', () {
    test('lastMonth keeps only absences within last 30 days', () async {
      final now = DateTime.now();

      final absences = [
        Absences(
          admitterId: null,
          admitterNote: '',
          confirmedAt: null,
          createdAt: now.subtract(const Duration(days: 10)),
          crewId: 199,
          endDate: now,
          id: 200,
          memberNote: '',
          rejectedAt: null,
          startDate: now.subtract(const Duration(days: 10)),
          type: AbsenceType.vacation,
          userId: 200,
          status: AbsenceStatus.approved,
          memberName: 'Alice',
        ),
        Absences(
          admitterId: null,
          admitterNote: '',
          confirmedAt: null,
          createdAt: now.subtract(const Duration(days: 40)),
          crewId: 199,
          endDate: now.subtract(const Duration(days: 35)),
          id: 201,
          memberNote: '',
          rejectedAt: null,
          startDate: now.subtract(const Duration(days: 40)),
          type: AbsenceType.sickness,
          userId: 201,
          status: AbsenceStatus.requested,
          memberName: 'Bob',
        ),
      ];

      // Seed data directly; no repo involved
      notifier.absences = absences;

      // Apply filter
      notifier.setDateFilter(DateRangeFilter.lastMonth);

      // Assert filtered list in state
      final list = container.read(absenceNotifierProvider).value!;
      expect(list.length, 1);
      expect(list.first.memberName, 'Alice');
    });

    test('last3Months keeps items within last 90 days', () async {
      final now = DateTime.now();

      final absences = [
        Absences(
          admitterId: null,
          admitterNote: '',
          confirmedAt: null,
          createdAt: now.subtract(const Duration(days: 10)),
          crewId: 63,
          endDate: now,
          id: 21,
          memberNote: '',
          rejectedAt: null,
          startDate: now.subtract(const Duration(days: 10)),
          type: AbsenceType.vacation,
          userId: 21,
          status: AbsenceStatus.approved,
          memberName: 'Alice',
        ),
        Absences(
          admitterId: null,
          admitterNote: '',
          confirmedAt: null,
          createdAt: now.subtract(const Duration(days: 40)),
          crewId: 63,
          endDate: now.subtract(const Duration(days: 35)),
          id: 121,
          memberNote: '',
          rejectedAt: null,
          startDate: now.subtract(const Duration(days: 40)),
          type: AbsenceType.sickness,
          userId: 121,
          status: AbsenceStatus.requested,
          memberName: 'Bob',
        ),
        Absences(
          admitterId: null,
          admitterNote: '',
          confirmedAt: null,
          createdAt: now.subtract(const Duration(days: 150)),
          crewId: 111,
          endDate: now.subtract(const Duration(days: 145)),
          id: 320,
          memberNote: '',
          rejectedAt: null,
          startDate: now.subtract(const Duration(days: 150)),
          type: AbsenceType.vacation,
          userId: 320,
          status: AbsenceStatus.rejected,
          memberName: 'Charlie',
        ),
      ];

      notifier.absences = absences;
      notifier.setDateFilter(DateRangeFilter.last3Months);

      final list = container.read(absenceNotifierProvider).value!;
      expect(list.length, 2);
      expect(list.map((a) => a.memberName), containsAll(['Alice', 'Bob']));
    });

    test('allTime keeps everything', () async {
      final now = DateTime.now();

      final absences = [
        Absences(
          admitterId: null,
          admitterNote: '',
          confirmedAt: null,
          createdAt: now.subtract(const Duration(days: 10)),
          crewId: 199,
          endDate: now,
          id: 200,
          memberNote: '',
          rejectedAt: null,
          startDate: now.subtract(const Duration(days: 10)),
          type: AbsenceType.vacation,
          userId: 200,
          status: AbsenceStatus.approved,
          memberName: 'Alice',
        ),
        Absences(
          admitterId: null,
          admitterNote: '',
          confirmedAt: null,
          createdAt: now.subtract(const Duration(days: 40)),
          crewId: 400,
          endDate: now.subtract(const Duration(days: 35)),
          id: 200,
          memberNote: '',
          rejectedAt: null,
          startDate: now.subtract(const Duration(days: 40)),
          type: AbsenceType.vacation,
          userId: 400,
          status: AbsenceStatus.approved,
          memberName: 'Alice',
        ),
        Absences(
          admitterId: null,
          admitterNote: '',
          confirmedAt: null,
          createdAt: now.subtract(const Duration(days: 150)),
          crewId: 199,
          endDate: now.subtract(const Duration(days: 145)),
          id: 300,
          memberNote: '',
          rejectedAt: null,
          startDate: now.subtract(const Duration(days: 10)),
          type: AbsenceType.vacation,
          userId: 300,
          status: AbsenceStatus.rejected,
          memberName: 'Charlie',
        ),
      ];

      notifier.absences = absences;
      notifier.setDateFilter(DateRangeFilter.allTime);

      final list = container.read(absenceNotifierProvider).value;
      expect(list?.length, 3);
      expect(
        list?.map((a) => a.memberName),
        containsAll(['Alice', 'Bob', 'Charlie']),
      );
    });
  });
}
