import 'package:freezed_annotation/freezed_annotation.dart';

part 'members.freezed.dart';
part 'members.g.dart';

@freezed
class Members with _$Members {
  const factory Members({
    required int crewId,
    required int id,
    required String image,
    required String name,
    required int userId,
  }) = _Members;

  factory Members.fromJson(Map<String, Object?> json) =>
      _$MembersFromJson(json);
}
