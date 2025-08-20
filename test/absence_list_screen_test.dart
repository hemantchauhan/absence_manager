import 'package:absence_manager/data/repositories/absence_repository/absence_repository.dart';
import 'package:absence_manager/data/repositories/members_repository/members_repository.dart';
import 'package:absence_manager/domain/models/absences.dart';
import 'package:absence_manager/domain/models/members.dart';
import 'package:absence_manager/main.dart';
import 'package:absence_manager/presentation/screens/absence_list_screen.dart';
import 'package:absence_manager/presentation/widgets/absence_card_widget.dart';
import 'package:absence_manager/presentation/widgets/absence_error_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'widget_test.dart';

// ---- Fake Repositories ---- //

class FakeAbsenceRepositoryEmpty implements AbsenceRepository {
  @override
  Future<(List<Absences>, int)> getAbsences({
    int page = 1,
    int limit = 10,
  }) async {
    await Future.delayed(const Duration(milliseconds: 100));
    List<Absences> empty = [];
    return Future.value((empty, 0)); //simulate empty
  }
}

class FakeAbsenceRepositoryError implements AbsenceRepository {
  @override
  Future<(List<Absences>, int)> getAbsences({int page = 1, int limit = 10}) {
    throw Exception("Network error"); // simulate error
  }
}

class FakeAbsenceRepositorySuccess implements AbsenceRepository {
  @override
  Future<(List<Absences>, int)> getAbsences({int page = 1, int limit = 10}) {
    return Future.value((
      [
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
          memberName: 'Bob',
        ),
        Absences(
          admitterId: null,
          admitterNote: '',
          confirmedAt: null,
          createdAt: DateTime(2025, 1, 1),
          crewId: 99,
          endDate: DateTime(2025, 1, 10),
          id: 1189,
          memberNote: '',
          rejectedAt: null,
          startDate: DateTime(2025, 1, 1),
          type: AbsenceType.sickness,
          userId: 1189,
          status: AbsenceStatus.rejected,
          memberName: 'Alice',
        ),
      ],
      0,
    ));
  }
}

class FakeMembersRepository implements MembersRepository {
  @override
  Future<List<Members>> getMembers() {
    return Future.value([
      Members(crewId: 13, id: 123, image: 'image', name: 'John', userId: 123),
      Members(crewId: 31, id: 132, image: 'image', name: 'Matt', userId: 132),
    ]);
  }
}

// ---- Tests ---- //

void main() {
  testWidgets('shows loading indicator when state is loading', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          absenceRepositoryProvider.overrideWithValue(
            FakeAbsenceRepositoryEmpty(),
          ),
          membersRepositoryProvider.overrideWithValue(FakeMembersRepository()),
        ],
        child: const MaterialApp(home: AbsenceListScreen()),
      ),
    );

    // first frame (loading)
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    //let async finish
    await tester.pumpAndSettle();

    //empty state text
    expect(find.text('No absences found'), findsOneWidget);
  });

  testWidgets('shows empty state when no absences are returned', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          absenceRepositoryProvider.overrideWithValue(
            FakeAbsenceRepositoryEmpty(),
          ),
          membersRepositoryProvider.overrideWithValue(FakeMembersRepository()),
        ],
        child: const MaterialApp(home: AbsenceListScreen()),
      ),
    );

    //let async finish
    await tester.pumpAndSettle();

    //empty state text
    expect(find.text('No absences found'), findsOneWidget);
  });

  testWidgets('shows error widget when repository throws error', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          absenceRepositoryProvider.overrideWithValue(
            FakeAbsenceRepositoryError(),
          ),
          membersRepositoryProvider.overrideWithValue(FakeMembersRepository()),
        ],
        child: const MaterialApp(home: AbsenceListScreen()),
      ),
    );

    await tester.pumpAndSettle();

    // Your ErrorStateWidget is expected
    expect(find.byType(ErrorStateWidget), findsOneWidget);
  });

  testWidgets('shows list of absences when data is available', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          absenceRepositoryProvider.overrideWithValue(
            FakeAbsenceRepositorySuccess(),
          ),
          membersRepositoryProvider.overrideWithValue(FakeMembersRepository()),
        ],
        child: const MaterialApp(home: AbsenceListScreen()),
      ),
    );

    await tester.pumpAndSettle();

    // Expect at least 2 cards
    expect(find.byType(CardWidget), findsNWidgets(2));

    // Verify names of members appear
    expect(find.text('Alice'), findsOneWidget);
    expect(find.text('Bob'), findsOneWidget);

    // Verify absence type text
    expect(find.textContaining('vacation'), findsOneWidget);
    expect(find.textContaining('sickness'), findsOneWidget);
  });
}
