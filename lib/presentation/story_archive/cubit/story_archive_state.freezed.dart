// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'story_archive_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$StoryArchiveState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(List<Map<String, dynamic>> stories) loaded,
    required TResult Function(String message) error,
    required TResult Function() unauthenticated,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(List<Map<String, dynamic>> stories)? loaded,
    TResult? Function(String message)? error,
    TResult? Function()? unauthenticated,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(List<Map<String, dynamic>> stories)? loaded,
    TResult Function(String message)? error,
    TResult Function()? unauthenticated,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryArchiveStateLoading value) loading,
    required TResult Function(StoryArchiveStateLoaded value) loaded,
    required TResult Function(StoryArchiveStateError value) error,
    required TResult Function(StoryArchiveStateUnauthenticated value)
        unauthenticated,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryArchiveStateLoading value)? loading,
    TResult? Function(StoryArchiveStateLoaded value)? loaded,
    TResult? Function(StoryArchiveStateError value)? error,
    TResult? Function(StoryArchiveStateUnauthenticated value)? unauthenticated,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryArchiveStateLoading value)? loading,
    TResult Function(StoryArchiveStateLoaded value)? loaded,
    TResult Function(StoryArchiveStateError value)? error,
    TResult Function(StoryArchiveStateUnauthenticated value)? unauthenticated,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoryArchiveStateCopyWith<$Res> {
  factory $StoryArchiveStateCopyWith(
          StoryArchiveState value, $Res Function(StoryArchiveState) then) =
      _$StoryArchiveStateCopyWithImpl<$Res, StoryArchiveState>;
}

/// @nodoc
class _$StoryArchiveStateCopyWithImpl<$Res, $Val extends StoryArchiveState>
    implements $StoryArchiveStateCopyWith<$Res> {
  _$StoryArchiveStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$StoryArchiveStateLoadingImplCopyWith<$Res> {
  factory _$$StoryArchiveStateLoadingImplCopyWith(
          _$StoryArchiveStateLoadingImpl value,
          $Res Function(_$StoryArchiveStateLoadingImpl) then) =
      __$$StoryArchiveStateLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StoryArchiveStateLoadingImplCopyWithImpl<$Res>
    extends _$StoryArchiveStateCopyWithImpl<$Res,
        _$StoryArchiveStateLoadingImpl>
    implements _$$StoryArchiveStateLoadingImplCopyWith<$Res> {
  __$$StoryArchiveStateLoadingImplCopyWithImpl(
      _$StoryArchiveStateLoadingImpl _value,
      $Res Function(_$StoryArchiveStateLoadingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$StoryArchiveStateLoadingImpl implements StoryArchiveStateLoading {
  const _$StoryArchiveStateLoadingImpl();

  @override
  String toString() {
    return 'StoryArchiveState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryArchiveStateLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(List<Map<String, dynamic>> stories) loaded,
    required TResult Function(String message) error,
    required TResult Function() unauthenticated,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(List<Map<String, dynamic>> stories)? loaded,
    TResult? Function(String message)? error,
    TResult? Function()? unauthenticated,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(List<Map<String, dynamic>> stories)? loaded,
    TResult Function(String message)? error,
    TResult Function()? unauthenticated,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryArchiveStateLoading value) loading,
    required TResult Function(StoryArchiveStateLoaded value) loaded,
    required TResult Function(StoryArchiveStateError value) error,
    required TResult Function(StoryArchiveStateUnauthenticated value)
        unauthenticated,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryArchiveStateLoading value)? loading,
    TResult? Function(StoryArchiveStateLoaded value)? loaded,
    TResult? Function(StoryArchiveStateError value)? error,
    TResult? Function(StoryArchiveStateUnauthenticated value)? unauthenticated,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryArchiveStateLoading value)? loading,
    TResult Function(StoryArchiveStateLoaded value)? loaded,
    TResult Function(StoryArchiveStateError value)? error,
    TResult Function(StoryArchiveStateUnauthenticated value)? unauthenticated,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class StoryArchiveStateLoading implements StoryArchiveState {
  const factory StoryArchiveStateLoading() = _$StoryArchiveStateLoadingImpl;
}

/// @nodoc
abstract class _$$StoryArchiveStateLoadedImplCopyWith<$Res> {
  factory _$$StoryArchiveStateLoadedImplCopyWith(
          _$StoryArchiveStateLoadedImpl value,
          $Res Function(_$StoryArchiveStateLoadedImpl) then) =
      __$$StoryArchiveStateLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<Map<String, dynamic>> stories});
}

/// @nodoc
class __$$StoryArchiveStateLoadedImplCopyWithImpl<$Res>
    extends _$StoryArchiveStateCopyWithImpl<$Res, _$StoryArchiveStateLoadedImpl>
    implements _$$StoryArchiveStateLoadedImplCopyWith<$Res> {
  __$$StoryArchiveStateLoadedImplCopyWithImpl(
      _$StoryArchiveStateLoadedImpl _value,
      $Res Function(_$StoryArchiveStateLoadedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? stories = null,
  }) {
    return _then(_$StoryArchiveStateLoadedImpl(
      null == stories
          ? _value._stories
          : stories // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
    ));
  }
}

/// @nodoc

class _$StoryArchiveStateLoadedImpl implements StoryArchiveStateLoaded {
  const _$StoryArchiveStateLoadedImpl(final List<Map<String, dynamic>> stories)
      : _stories = stories;

  final List<Map<String, dynamic>> _stories;
  @override
  List<Map<String, dynamic>> get stories {
    if (_stories is EqualUnmodifiableListView) return _stories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_stories);
  }

  @override
  String toString() {
    return 'StoryArchiveState.loaded(stories: $stories)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryArchiveStateLoadedImpl &&
            const DeepCollectionEquality().equals(other._stories, _stories));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_stories));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StoryArchiveStateLoadedImplCopyWith<_$StoryArchiveStateLoadedImpl>
      get copyWith => __$$StoryArchiveStateLoadedImplCopyWithImpl<
          _$StoryArchiveStateLoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(List<Map<String, dynamic>> stories) loaded,
    required TResult Function(String message) error,
    required TResult Function() unauthenticated,
  }) {
    return loaded(stories);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(List<Map<String, dynamic>> stories)? loaded,
    TResult? Function(String message)? error,
    TResult? Function()? unauthenticated,
  }) {
    return loaded?.call(stories);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(List<Map<String, dynamic>> stories)? loaded,
    TResult Function(String message)? error,
    TResult Function()? unauthenticated,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(stories);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryArchiveStateLoading value) loading,
    required TResult Function(StoryArchiveStateLoaded value) loaded,
    required TResult Function(StoryArchiveStateError value) error,
    required TResult Function(StoryArchiveStateUnauthenticated value)
        unauthenticated,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryArchiveStateLoading value)? loading,
    TResult? Function(StoryArchiveStateLoaded value)? loaded,
    TResult? Function(StoryArchiveStateError value)? error,
    TResult? Function(StoryArchiveStateUnauthenticated value)? unauthenticated,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryArchiveStateLoading value)? loading,
    TResult Function(StoryArchiveStateLoaded value)? loaded,
    TResult Function(StoryArchiveStateError value)? error,
    TResult Function(StoryArchiveStateUnauthenticated value)? unauthenticated,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class StoryArchiveStateLoaded implements StoryArchiveState {
  const factory StoryArchiveStateLoaded(
      final List<Map<String, dynamic>> stories) = _$StoryArchiveStateLoadedImpl;

  List<Map<String, dynamic>> get stories;
  @JsonKey(ignore: true)
  _$$StoryArchiveStateLoadedImplCopyWith<_$StoryArchiveStateLoadedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StoryArchiveStateErrorImplCopyWith<$Res> {
  factory _$$StoryArchiveStateErrorImplCopyWith(
          _$StoryArchiveStateErrorImpl value,
          $Res Function(_$StoryArchiveStateErrorImpl) then) =
      __$$StoryArchiveStateErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$StoryArchiveStateErrorImplCopyWithImpl<$Res>
    extends _$StoryArchiveStateCopyWithImpl<$Res, _$StoryArchiveStateErrorImpl>
    implements _$$StoryArchiveStateErrorImplCopyWith<$Res> {
  __$$StoryArchiveStateErrorImplCopyWithImpl(
      _$StoryArchiveStateErrorImpl _value,
      $Res Function(_$StoryArchiveStateErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$StoryArchiveStateErrorImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$StoryArchiveStateErrorImpl implements StoryArchiveStateError {
  const _$StoryArchiveStateErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'StoryArchiveState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryArchiveStateErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StoryArchiveStateErrorImplCopyWith<_$StoryArchiveStateErrorImpl>
      get copyWith => __$$StoryArchiveStateErrorImplCopyWithImpl<
          _$StoryArchiveStateErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(List<Map<String, dynamic>> stories) loaded,
    required TResult Function(String message) error,
    required TResult Function() unauthenticated,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(List<Map<String, dynamic>> stories)? loaded,
    TResult? Function(String message)? error,
    TResult? Function()? unauthenticated,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(List<Map<String, dynamic>> stories)? loaded,
    TResult Function(String message)? error,
    TResult Function()? unauthenticated,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryArchiveStateLoading value) loading,
    required TResult Function(StoryArchiveStateLoaded value) loaded,
    required TResult Function(StoryArchiveStateError value) error,
    required TResult Function(StoryArchiveStateUnauthenticated value)
        unauthenticated,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryArchiveStateLoading value)? loading,
    TResult? Function(StoryArchiveStateLoaded value)? loaded,
    TResult? Function(StoryArchiveStateError value)? error,
    TResult? Function(StoryArchiveStateUnauthenticated value)? unauthenticated,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryArchiveStateLoading value)? loading,
    TResult Function(StoryArchiveStateLoaded value)? loaded,
    TResult Function(StoryArchiveStateError value)? error,
    TResult Function(StoryArchiveStateUnauthenticated value)? unauthenticated,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class StoryArchiveStateError implements StoryArchiveState {
  const factory StoryArchiveStateError(final String message) =
      _$StoryArchiveStateErrorImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$StoryArchiveStateErrorImplCopyWith<_$StoryArchiveStateErrorImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StoryArchiveStateUnauthenticatedImplCopyWith<$Res> {
  factory _$$StoryArchiveStateUnauthenticatedImplCopyWith(
          _$StoryArchiveStateUnauthenticatedImpl value,
          $Res Function(_$StoryArchiveStateUnauthenticatedImpl) then) =
      __$$StoryArchiveStateUnauthenticatedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StoryArchiveStateUnauthenticatedImplCopyWithImpl<$Res>
    extends _$StoryArchiveStateCopyWithImpl<$Res,
        _$StoryArchiveStateUnauthenticatedImpl>
    implements _$$StoryArchiveStateUnauthenticatedImplCopyWith<$Res> {
  __$$StoryArchiveStateUnauthenticatedImplCopyWithImpl(
      _$StoryArchiveStateUnauthenticatedImpl _value,
      $Res Function(_$StoryArchiveStateUnauthenticatedImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$StoryArchiveStateUnauthenticatedImpl
    implements StoryArchiveStateUnauthenticated {
  const _$StoryArchiveStateUnauthenticatedImpl();

  @override
  String toString() {
    return 'StoryArchiveState.unauthenticated()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryArchiveStateUnauthenticatedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(List<Map<String, dynamic>> stories) loaded,
    required TResult Function(String message) error,
    required TResult Function() unauthenticated,
  }) {
    return unauthenticated();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(List<Map<String, dynamic>> stories)? loaded,
    TResult? Function(String message)? error,
    TResult? Function()? unauthenticated,
  }) {
    return unauthenticated?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(List<Map<String, dynamic>> stories)? loaded,
    TResult Function(String message)? error,
    TResult Function()? unauthenticated,
    required TResult orElse(),
  }) {
    if (unauthenticated != null) {
      return unauthenticated();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryArchiveStateLoading value) loading,
    required TResult Function(StoryArchiveStateLoaded value) loaded,
    required TResult Function(StoryArchiveStateError value) error,
    required TResult Function(StoryArchiveStateUnauthenticated value)
        unauthenticated,
  }) {
    return unauthenticated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryArchiveStateLoading value)? loading,
    TResult? Function(StoryArchiveStateLoaded value)? loaded,
    TResult? Function(StoryArchiveStateError value)? error,
    TResult? Function(StoryArchiveStateUnauthenticated value)? unauthenticated,
  }) {
    return unauthenticated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryArchiveStateLoading value)? loading,
    TResult Function(StoryArchiveStateLoaded value)? loaded,
    TResult Function(StoryArchiveStateError value)? error,
    TResult Function(StoryArchiveStateUnauthenticated value)? unauthenticated,
    required TResult orElse(),
  }) {
    if (unauthenticated != null) {
      return unauthenticated(this);
    }
    return orElse();
  }
}

abstract class StoryArchiveStateUnauthenticated implements StoryArchiveState {
  const factory StoryArchiveStateUnauthenticated() =
      _$StoryArchiveStateUnauthenticatedImpl;
}
