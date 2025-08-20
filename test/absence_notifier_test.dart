import 'package:absence_manager/data/repositories/absence_repository/absence_repository.dart';
import 'package:absence_manager/domain/models/absences.dart';
import 'package:absence_manager/main.dart';
import 'package:absence_manager/presentation/provider/absence_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

//Mock for the repository
class MockAbsenceRepository extends Mock implements AbsenceRepository {}

void main() {
  late MockAbsenceRepository mockRepository;
  late ProviderContainer container;

  setUp(() {
    mockRepository = MockAbsenceRepository();
    container = ProviderContainer(
      overrides: [absenceRepositoryProvider.overrideWithValue(mockRepository)],
    );
  });

  tearDown(() {
    container.dispose();
  });

  test('loads absences successfully', () async {
    //mock data
    final fakeAbsences = [
      Absences(
        admitterId: null,
        admitterNote: 'Approved',
        confirmedAt: null,
        createdAt: DateTime(2025, 1, 1),
        crewId: 99,
        endDate: DateTime(2025, 1, 10),
        id: 1189,
        memberNote: 'Family trip',
        rejectedAt: null,
        startDate: DateTime(2025, 1, 1),
        type: AbsenceType.vacation,
        userId: 1189,
        status: AbsenceStatus.approved,
        memberName: 'John Doe',
      ),
    ];

    when(
      () => mockRepository.getAbsences(page: any(named: "page")),
    ).thenAnswer((_) async => (fakeAbsences, fakeAbsences.length));

    final notifier = container.read(absenceNotifierProvider.notifier);

    //load absences
    await notifier.loadAbsences(mockRepository);

    //Assert
    expect(notifier.state.value, isNotEmpty);
    expect(notifier.state.value!.first.memberName, equals("John Doe"));
  });

  test('emits error when repository throws', () async {
    when(
      () => mockRepository.getAbsences(page: any(named: "page")),
    ).thenAnswer((_) async => throw Exception('Network error'));

    final notifier = container.read(absenceNotifierProvider.notifier);

    //load absences
    await notifier.loadAbsences(mockRepository);

    expect(notifier.state, isA<AsyncError>());
  });

  test('loads more absences when loadMore is called', () async {
    //First page mock
    when(() => mockRepository.getAbsences(page: 1, limit: 10)).thenAnswer(
      (_) async => (
        List.generate(
          10,
          (i) => Absences(
            admitterId: null,
            admitterNote: '',
            confirmedAt: null,
            createdAt: DateTime.now().subtract(Duration(days: 30 - i)),
            crewId: 99,
            endDate: DateTime.now().subtract(Duration(days: 29 - i)),
            id: i,
            memberNote: '',
            rejectedAt: null,
            startDate: DateTime.now().subtract(Duration(days: 30 - i)),
            type: AbsenceType.vacation,
            userId: i,
            status: AbsenceStatus.approved,
            memberName: 'User $i',
          ),
        ),
        42,
      ),
    );

    //Second page mock
    when(() => mockRepository.getAbsences(page: 2, limit: 10)).thenAnswer(
      (_) async => (
        List.generate(
          10,
          (i) => Absences(
            admitterId: null,
            admitterNote: '',
            confirmedAt: null,
            createdAt: DateTime.now().subtract(Duration(days: 30 - i)),
            crewId: 99,
            endDate: DateTime.now().subtract(Duration(days: 29 - i)),
            id: i,
            memberNote: '',
            rejectedAt: null,
            startDate: DateTime.now().subtract(Duration(days: 30 - i)),
            type: AbsenceType.vacation,
            userId: i,
            status: AbsenceStatus.approved,
            memberName: 'User $i',
          ),
        ),
        42,
      ),
    );

    final notifier = container.read(absenceNotifierProvider.notifier);

    //Load first page
    await notifier.loadAbsences(mockRepository);

    expect(notifier.state.value, hasLength(10));
    expect(notifier.totalCount, 42);

    //Load second page
    await notifier.loadMore();

    //Should now contain 20 items
    expect(notifier.state.value, hasLength(20));
  });

  test('applies absence type filter correctly', () async {
    final vacationAbsences = [
      Absences(
        admitterId: null,
        admitterNote: '',
        confirmedAt: null,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        crewId: 88,
        endDate: DateTime.now().subtract(const Duration(days: 3)),
        id: 100,
        memberNote: '',
        rejectedAt: null,
        startDate: DateTime.now().subtract(const Duration(days: 5)),
        type: AbsenceType.vacation,
        userId: 100,
        status: AbsenceStatus.approved,
        memberName: 'John',
      ),
      Absences(
        admitterId: null,
        admitterNote: '',
        confirmedAt: null,
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
        crewId: 99,
        endDate: DateTime.now().subtract(const Duration(days: 14)),
        id: 101,
        memberNote: '',
        rejectedAt: null,
        startDate: DateTime.now().subtract(const Duration(days: 15)),
        type: AbsenceType.sickness,
        userId: 101,
        status: AbsenceStatus.approved,
        memberName: 'John',
      ),
    ];

    when(
      () => mockRepository.getAbsences(page: 1, limit: 10),
    ).thenAnswer((_) async => (vacationAbsences, vacationAbsences.length));

    final notifier = container.read(absenceNotifierProvider.notifier);
    //Load absences
    await notifier.loadAbsences(mockRepository);

    //Apply type filter
    notifier.setTypeFilter(AbsenceType.vacation);

    expect(
      notifier.filteredAbsences.every((a) => a.type == AbsenceType.vacation),
      true,
    );
    expect(notifier.filteredAbsences.length, 1);
  });
}
