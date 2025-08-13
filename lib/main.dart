import 'package:absence_manager/core/constants/app_strings.dart';
import 'package:absence_manager/presentation/screens/absence_list_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const AbsenceManagerApp());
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
