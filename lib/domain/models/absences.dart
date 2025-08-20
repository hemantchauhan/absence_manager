import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

enum AbsenceType { vacation, sickness }

enum AbsenceStatus { requested, approved, rejected }

class Absences {
  final int? admitterId;
  final String admitterNote;
  final DateTime? confirmedAt;
  final DateTime createdAt;
  final int crewId;
  final DateTime endDate;
  final int id;
  final String memberNote;
  final DateTime? rejectedAt;
  final DateTime startDate;
  final AbsenceType type;
  final int userId;

  AbsenceStatus? status;
  String memberName = "";

  Absences({
    required this.admitterId,
    required this.admitterNote,
    required this.confirmedAt,
    required this.createdAt,
    required this.crewId,
    required this.endDate,
    required this.id,
    required this.memberNote,
    required this.rejectedAt,
    required this.startDate,
    required this.type,
    required this.userId,
    required this.status,
    this.memberName = '',
  });

  Absences copyWith({
    int? admitterId,
    String? admitterNote,
    DateTime? confirmedAt,
    DateTime? createdAt,
    int? crewId,
    DateTime? endDate,
    int? id,
    String? memberNote,
    DateTime? rejectedAt,
    DateTime? startDate,
    AbsenceType? type,
    int? userId,
    AbsenceStatus? status,
  }) => Absences(
    admitterId: admitterId ?? this.admitterId,
    admitterNote: admitterNote ?? this.admitterNote,
    confirmedAt: confirmedAt ?? this.confirmedAt,
    createdAt: createdAt ?? this.createdAt,
    crewId: crewId ?? this.crewId,
    endDate: endDate ?? this.endDate,
    id: id ?? this.id,
    memberNote: memberNote ?? this.memberNote,
    rejectedAt: rejectedAt ?? this.rejectedAt,
    startDate: startDate ?? this.startDate,
    type: type ?? this.type,
    userId: userId ?? this.userId,
    status: status ?? this.status,
  );

  factory Absences.fromJson(Map<String, dynamic> json) {
    DateTime? confirmedAt =
        json["confirmedAt"] == null
            ? null
            : DateTime.tryParse(json["confirmedAt"]);

    DateTime? rejectedAt =
        json["rejectedAt"] == null
            ? null
            : DateTime.tryParse(json["rejectedAt"]);

    return Absences(
      admitterId: json["admitterId"],
      admitterNote: json["admitterNote"],
      confirmedAt: confirmedAt,
      createdAt: DateTime.parse(json["createdAt"]),
      crewId: json["crewId"],
      endDate: DateTime.parse(json["endDate"]),
      id: json["id"],
      memberNote: json["memberNote"],
      rejectedAt: rejectedAt,
      startDate: DateTime.parse(json["startDate"]),
      type: typeValues.map[json["type"]]!,
      userId: json["userId"],
      status: getAbsenceStatus(confirmedAt, rejectedAt),
    );
  }

  String get period =>
      '${DateFormat('MMM dd').format(startDate)} - ${DateFormat('MMM dd').format(endDate)}';

  Map<String, dynamic> toJson() => {
    "admitterId": admitterId,
    "admitterNote": admitterNote,
    "confirmedAt": confirmedAt?.toIso8601String(),
    "createdAt": createdAt.toIso8601String(),
    "crewId": crewId,
    "endDate":
        "${endDate.year.toString().padLeft(4, '0')}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}",
    "id": id,
    "memberNote": memberNote,
    "rejectedAt": rejectedAt?.toIso8601String(),
    "startDate":
        "${startDate.year.toString().padLeft(4, '0')}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}",
    "type": typeValues.reverse[type],
    "userId": userId,
  };

  Color statusColor() {
    switch (status) {
      case AbsenceStatus.requested:
        return Colors.orange;
      case AbsenceStatus.approved:
        return Colors.green;
      case AbsenceStatus.rejected:
        return Colors.red;
      case null:
        return Colors.grey;
    }
  }
}

AbsenceStatus getAbsenceStatus(DateTime? confirmedAt, DateTime? rejectedAt) {
  AbsenceStatus status = AbsenceStatus.requested;
  if (confirmedAt != null) {
    status = AbsenceStatus.approved;
  } else if (rejectedAt != null) {
    status = AbsenceStatus.rejected;
  }

  return status;
}

final typeValues = EnumValues({
  "sickness": AbsenceType.sickness,
  "vacation": AbsenceType.vacation,
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
