import 'package:absence_manager/core/constants/app_strings.dart';
import 'package:absence_manager/data/repositories/absence_repository/absence_repository.dart';
import 'package:absence_manager/data/repositories/absence_repository/absence_repository_local.dart';
import 'package:absence_manager/data/repositories/absence_repository/absence_repository_remote.dart';
import 'package:absence_manager/data/repositories/members_repository/members_repository.dart';
import 'package:absence_manager/data/repositories/members_repository/members_repository_local.dart';
import 'package:absence_manager/data/repositories/members_repository/members_repository_remote.dart';
import 'package:absence_manager/data/service/api_client.dart';
import 'package:absence_manager/data/service/api_client_remote.dart';
import 'package:absence_manager/presentation/screens/absence_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(ProviderScope(child: const AbsenceManagerApp()));
}

class AbsenceManagerApp extends StatelessWidget {
  const AbsenceManagerApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appTitle,
      home: const AbsenceListScreen(),
    );
  }
}

// Dependency injection providers

final localApiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient();
});

final remoteApiClientProvider = Provider<RemoteApiClient>((ref) {
  return RemoteApiClient();
});

final absenceRepositoryProvider = Provider<AbsenceRepository>((ref) {
  return AbsenceRepositoryLocal(
    localDataService: ref.read(localApiClientProvider),
  );
});

final membersRepositoryProvider = Provider<MembersRepository>((ref) {
  return MembersRepositoryLocal(
    localDataService: ref.read(localApiClientProvider),
  );
});

final absenceRepositoryProviderRemote = Provider<AbsenceRepository>((ref) {
  return AbsenceRepositoryRemote(apiClient: ref.read(remoteApiClientProvider));
});

final membersRepositoryProviderRemote = Provider<MembersRepository>((ref) {
  return MembersRepositoryRemote(apiClient: ref.read(remoteApiClientProvider));
});
