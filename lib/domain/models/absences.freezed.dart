// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'absences.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Absences _$AbsencesFromJson(Map<String, dynamic> json) {
  return _Absences.fromJson(json);
}

/// @nodoc
mixin _$Absences {
  String? get admitterId => throw _privateConstructorUsedError;
  String get admitterNote => throw _privateConstructorUsedError;
  DateTime get confirmedAt => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  int get crewId => throw _privateConstructorUsedError;
  DateTime get endDate => throw _privateConstructorUsedError;
  int get id => throw _privateConstructorUsedError;
  String get memberNote => throw _privateConstructorUsedError;
  DateTime? get rejectedAt => throw _privateConstructorUsedError;
  DateTime get startDate => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  int get userId => throw _privateConstructorUsedError;

  /// Serializes this Absences to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Absences
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AbsencesCopyWith<Absences> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AbsencesCopyWith<$Res> {
  factory $AbsencesCopyWith(Absences value, $Res Function(Absences) then) =
      _$AbsencesCopyWithImpl<$Res, Absences>;
  @useResult
  $Res call({
    String? admitterId,
    String admitterNote,
    DateTime confirmedAt,
    DateTime createdAt,
    int crewId,
    DateTime endDate,
    int id,
    String memberNote,
    DateTime? rejectedAt,
    DateTime startDate,
    String type,
    int userId,
  });
}

/// @nodoc
class _$AbsencesCopyWithImpl<$Res, $Val extends Absences>
    implements $AbsencesCopyWith<$Res> {
  _$AbsencesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Absences
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? admitterId = freezed,
    Object? admitterNote = null,
    Object? confirmedAt = null,
    Object? createdAt = null,
    Object? crewId = null,
    Object? endDate = null,
    Object? id = null,
    Object? memberNote = null,
    Object? rejectedAt = freezed,
    Object? startDate = null,
    Object? type = null,
    Object? userId = null,
  }) {
    return _then(
      _value.copyWith(
            admitterId:
                freezed == admitterId
                    ? _value.admitterId
                    : admitterId // ignore: cast_nullable_to_non_nullable
                        as String?,
            admitterNote:
                null == admitterNote
                    ? _value.admitterNote
                    : admitterNote // ignore: cast_nullable_to_non_nullable
                        as String,
            confirmedAt:
                null == confirmedAt
                    ? _value.confirmedAt
                    : confirmedAt // ignore: cast_nullable_to_non_nullable
                        as DateTime,
            createdAt:
                null == createdAt
                    ? _value.createdAt
                    : createdAt // ignore: cast_nullable_to_non_nullable
                        as DateTime,
            crewId:
                null == crewId
                    ? _value.crewId
                    : crewId // ignore: cast_nullable_to_non_nullable
                        as int,
            endDate:
                null == endDate
                    ? _value.endDate
                    : endDate // ignore: cast_nullable_to_non_nullable
                        as DateTime,
            id:
                null == id
                    ? _value.id
                    : id // ignore: cast_nullable_to_non_nullable
                        as int,
            memberNote:
                null == memberNote
                    ? _value.memberNote
                    : memberNote // ignore: cast_nullable_to_non_nullable
                        as String,
            rejectedAt:
                freezed == rejectedAt
                    ? _value.rejectedAt
                    : rejectedAt // ignore: cast_nullable_to_non_nullable
                        as DateTime?,
            startDate:
                null == startDate
                    ? _value.startDate
                    : startDate // ignore: cast_nullable_to_non_nullable
                        as DateTime,
            type:
                null == type
                    ? _value.type
                    : type // ignore: cast_nullable_to_non_nullable
                        as String,
            userId:
                null == userId
                    ? _value.userId
                    : userId // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AbsencesImplCopyWith<$Res>
    implements $AbsencesCopyWith<$Res> {
  factory _$$AbsencesImplCopyWith(
    _$AbsencesImpl value,
    $Res Function(_$AbsencesImpl) then,
  ) = __$$AbsencesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? admitterId,
    String admitterNote,
    DateTime confirmedAt,
    DateTime createdAt,
    int crewId,
    DateTime endDate,
    int id,
    String memberNote,
    DateTime? rejectedAt,
    DateTime startDate,
    String type,
    int userId,
  });
}

/// @nodoc
class __$$AbsencesImplCopyWithImpl<$Res>
    extends _$AbsencesCopyWithImpl<$Res, _$AbsencesImpl>
    implements _$$AbsencesImplCopyWith<$Res> {
  __$$AbsencesImplCopyWithImpl(
    _$AbsencesImpl _value,
    $Res Function(_$AbsencesImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Absences
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? admitterId = freezed,
    Object? admitterNote = null,
    Object? confirmedAt = null,
    Object? createdAt = null,
    Object? crewId = null,
    Object? endDate = null,
    Object? id = null,
    Object? memberNote = null,
    Object? rejectedAt = freezed,
    Object? startDate = null,
    Object? type = null,
    Object? userId = null,
  }) {
    return _then(
      _$AbsencesImpl(
        admitterId:
            freezed == admitterId
                ? _value.admitterId
                : admitterId // ignore: cast_nullable_to_non_nullable
                    as String?,
        admitterNote:
            null == admitterNote
                ? _value.admitterNote
                : admitterNote // ignore: cast_nullable_to_non_nullable
                    as String,
        confirmedAt:
            null == confirmedAt
                ? _value.confirmedAt
                : confirmedAt // ignore: cast_nullable_to_non_nullable
                    as DateTime,
        createdAt:
            null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                    as DateTime,
        crewId:
            null == crewId
                ? _value.crewId
                : crewId // ignore: cast_nullable_to_non_nullable
                    as int,
        endDate:
            null == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                    as DateTime,
        id:
            null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                    as int,
        memberNote:
            null == memberNote
                ? _value.memberNote
                : memberNote // ignore: cast_nullable_to_non_nullable
                    as String,
        rejectedAt:
            freezed == rejectedAt
                ? _value.rejectedAt
                : rejectedAt // ignore: cast_nullable_to_non_nullable
                    as DateTime?,
        startDate:
            null == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                    as DateTime,
        type:
            null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                    as String,
        userId:
            null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AbsencesImpl implements _Absences {
  const _$AbsencesImpl({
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
  });

  factory _$AbsencesImpl.fromJson(Map<String, dynamic> json) =>
      _$$AbsencesImplFromJson(json);

  @override
  final String? admitterId;
  @override
  final String admitterNote;
  @override
  final DateTime confirmedAt;
  @override
  final DateTime createdAt;
  @override
  final int crewId;
  @override
  final DateTime endDate;
  @override
  final int id;
  @override
  final String memberNote;
  @override
  final DateTime? rejectedAt;
  @override
  final DateTime startDate;
  @override
  final String type;
  @override
  final int userId;

  @override
  String toString() {
    return 'Absences(admitterId: $admitterId, admitterNote: $admitterNote, confirmedAt: $confirmedAt, createdAt: $createdAt, crewId: $crewId, endDate: $endDate, id: $id, memberNote: $memberNote, rejectedAt: $rejectedAt, startDate: $startDate, type: $type, userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AbsencesImpl &&
            (identical(other.admitterId, admitterId) ||
                other.admitterId == admitterId) &&
            (identical(other.admitterNote, admitterNote) ||
                other.admitterNote == admitterNote) &&
            (identical(other.confirmedAt, confirmedAt) ||
                other.confirmedAt == confirmedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.crewId, crewId) || other.crewId == crewId) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.memberNote, memberNote) ||
                other.memberNote == memberNote) &&
            (identical(other.rejectedAt, rejectedAt) ||
                other.rejectedAt == rejectedAt) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    admitterId,
    admitterNote,
    confirmedAt,
    createdAt,
    crewId,
    endDate,
    id,
    memberNote,
    rejectedAt,
    startDate,
    type,
    userId,
  );

  /// Create a copy of Absences
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AbsencesImplCopyWith<_$AbsencesImpl> get copyWith =>
      __$$AbsencesImplCopyWithImpl<_$AbsencesImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AbsencesImplToJson(this);
  }
}

abstract class _Absences implements Absences {
  const factory _Absences({
    required final String? admitterId,
    required final String admitterNote,
    required final DateTime confirmedAt,
    required final DateTime createdAt,
    required final int crewId,
    required final DateTime endDate,
    required final int id,
    required final String memberNote,
    required final DateTime? rejectedAt,
    required final DateTime startDate,
    required final String type,
    required final int userId,
  }) = _$AbsencesImpl;

  factory _Absences.fromJson(Map<String, dynamic> json) =
      _$AbsencesImpl.fromJson;

  @override
  String? get admitterId;
  @override
  String get admitterNote;
  @override
  DateTime get confirmedAt;
  @override
  DateTime get createdAt;
  @override
  int get crewId;
  @override
  DateTime get endDate;
  @override
  int get id;
  @override
  String get memberNote;
  @override
  DateTime? get rejectedAt;
  @override
  DateTime get startDate;
  @override
  String get type;
  @override
  int get userId;

  /// Create a copy of Absences
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AbsencesImplCopyWith<_$AbsencesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
