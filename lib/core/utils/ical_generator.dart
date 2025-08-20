import 'dart:io';
import 'package:absence_manager/domain/models/absences.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';

class ICalGenerate {
  Future<void> generateICal(List<Absences> absences) async {
    final buffer = StringBuffer();
    buffer.writeln("BEGIN:VCALENDAR");
    buffer.writeln("VERSION:2.0");
    buffer.writeln("PRODID:-//AbsenceApp//EN");

    for (var absence in absences) {
      buffer.writeln("BEGIN:VEVENT");
      buffer.writeln("UID:${absence.id}@absenceapp.com");
      buffer.writeln(
        "DTSTAMP:${DateFormat("yyyyMMdd'T'HHmmss'Z'").format(DateTime.now().toUtc())}",
      );
      buffer.writeln(
        "DTSTART:${DateFormat("yyyyMMdd'T'HHmmss'Z'").format(absence.startDate.toUtc())}",
      );
      buffer.writeln(
        "DTEND:${DateFormat("yyyyMMdd'T'HHmmss'Z'").format(absence.endDate.toUtc())}",
      );
      buffer.writeln("SUMMARY:${absence.type.name} - ${absence.memberName}");
      buffer.writeln("DESCRIPTION:${absence.status?.name}");
      buffer.writeln("END:VEVENT");
    }

    buffer.writeln("END:VCALENDAR");

    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/absences.ics');
    await file.writeAsString(buffer.toString());
  }
}
