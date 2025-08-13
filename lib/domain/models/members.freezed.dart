// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'members.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Members _$MembersFromJson(Map<String, dynamic> json) {
  return _Members.fromJson(json);
}

/// @nodoc
mixin _$Members {
  int get crewId => throw _privateConstructorUsedError;
  int get id => throw _privateConstructorUsedError;
  String get image => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get userId => throw _privateConstructorUsedError;

  /// Serializes this Members to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Members
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MembersCopyWith<Members> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MembersCopyWith<$Res> {
  factory $MembersCopyWith(Members value, $Res Function(Members) then) =
      _$MembersCopyWithImpl<$Res, Members>;
  @useResult
  $Res call({int crewId, int id, String image, String name, int userId});
}

/// @nodoc
class _$MembersCopyWithImpl<$Res, $Val extends Members>
    implements $MembersCopyWith<$Res> {
  _$MembersCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Members
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? crewId = null,
    Object? id = null,
    Object? image = null,
    Object? name = null,
    Object? userId = null,
  }) {
    return _then(
      _value.copyWith(
            crewId:
                null == crewId
                    ? _value.crewId
                    : crewId // ignore: cast_nullable_to_non_nullable
                        as int,
            id:
                null == id
                    ? _value.id
                    : id // ignore: cast_nullable_to_non_nullable
                        as int,
            image:
                null == image
                    ? _value.image
                    : image // ignore: cast_nullable_to_non_nullable
                        as String,
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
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
abstract class _$$MembersImplCopyWith<$Res> implements $MembersCopyWith<$Res> {
  factory _$$MembersImplCopyWith(
    _$MembersImpl value,
    $Res Function(_$MembersImpl) then,
  ) = __$$MembersImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int crewId, int id, String image, String name, int userId});
}

/// @nodoc
class __$$MembersImplCopyWithImpl<$Res>
    extends _$MembersCopyWithImpl<$Res, _$MembersImpl>
    implements _$$MembersImplCopyWith<$Res> {
  __$$MembersImplCopyWithImpl(
    _$MembersImpl _value,
    $Res Function(_$MembersImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Members
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? crewId = null,
    Object? id = null,
    Object? image = null,
    Object? name = null,
    Object? userId = null,
  }) {
    return _then(
      _$MembersImpl(
        crewId:
            null == crewId
                ? _value.crewId
                : crewId // ignore: cast_nullable_to_non_nullable
                    as int,
        id:
            null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                    as int,
        image:
            null == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                    as String,
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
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
class _$MembersImpl implements _Members {
  const _$MembersImpl({
    required this.crewId,
    required this.id,
    required this.image,
    required this.name,
    required this.userId,
  });

  factory _$MembersImpl.fromJson(Map<String, dynamic> json) =>
      _$$MembersImplFromJson(json);

  @override
  final int crewId;
  @override
  final int id;
  @override
  final String image;
  @override
  final String name;
  @override
  final int userId;

  @override
  String toString() {
    return 'Members(crewId: $crewId, id: $id, image: $image, name: $name, userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MembersImpl &&
            (identical(other.crewId, crewId) || other.crewId == crewId) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, crewId, id, image, name, userId);

  /// Create a copy of Members
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MembersImplCopyWith<_$MembersImpl> get copyWith =>
      __$$MembersImplCopyWithImpl<_$MembersImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MembersImplToJson(this);
  }
}

abstract class _Members implements Members {
  const factory _Members({
    required final int crewId,
    required final int id,
    required final String image,
    required final String name,
    required final int userId,
  }) = _$MembersImpl;

  factory _Members.fromJson(Map<String, dynamic> json) = _$MembersImpl.fromJson;

  @override
  int get crewId;
  @override
  int get id;
  @override
  String get image;
  @override
  String get name;
  @override
  int get userId;

  /// Create a copy of Members
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MembersImplCopyWith<_$MembersImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
