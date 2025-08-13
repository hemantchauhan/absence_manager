import 'package:freezed_annotation/freezed_annotation.dart';

part 'absences.freezed.dart';
part 'absences.g.dart';

@freezed
class Absences with _$Absences {
  const factory Absences({
    required String? admitterId,
    required String admitterNote,
    required DateTime confirmedAt,
    required DateTime createdAt,
    required int crewId,
    required DateTime endDate,
    required int id,
    required String memberNote,
    required DateTime? rejectedAt,
    required DateTime startDate,
    required String type,
    required int userId,
  }) = _Absences;

  factory Absences.fromJson(Map<String, Object?> json) =>
      _$AbsencesFromJson(json);
}
