// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'story_creation_information_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$StoryCreationInformationState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int credits) initial,
    required TResult Function() loading,
    required TResult Function() generating,
    required TResult Function(String message) loaded,
    required TResult Function(StoryModel story) success,
    required TResult Function(String errorMessage) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int credits)? initial,
    TResult? Function()? loading,
    TResult? Function()? generating,
    TResult? Function(String message)? loaded,
    TResult? Function(StoryModel story)? success,
    TResult? Function(String errorMessage)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int credits)? initial,
    TResult Function()? loading,
    TResult Function()? generating,
    TResult Function(String message)? loaded,
    TResult Function(StoryModel story)? success,
    TResult Function(String errorMessage)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryCreationInformationStateInitial value)
        initial,
    required TResult Function(StoryCreationInformationStateLoading value)
        loading,
    required TResult Function(StoryCreationInformationStateGenerating value)
        generating,
    required TResult Function(StoryCreationInformationStateLoaded value) loaded,
    required TResult Function(StoryCreationInformationStateSuccess value)
        success,
    required TResult Function(StoryCreationInformationStateError value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryCreationInformationStateInitial value)? initial,
    TResult? Function(StoryCreationInformationStateLoading value)? loading,
    TResult? Function(StoryCreationInformationStateGenerating value)?
        generating,
    TResult? Function(StoryCreationInformationStateLoaded value)? loaded,
    TResult? Function(StoryCreationInformationStateSuccess value)? success,
    TResult? Function(StoryCreationInformationStateError value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryCreationInformationStateInitial value)? initial,
    TResult Function(StoryCreationInformationStateLoading value)? loading,
    TResult Function(StoryCreationInformationStateGenerating value)? generating,
    TResult Function(StoryCreationInformationStateLoaded value)? loaded,
    TResult Function(StoryCreationInformationStateSuccess value)? success,
    TResult Function(StoryCreationInformationStateError value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoryCreationInformationStateCopyWith<$Res> {
  factory $StoryCreationInformationStateCopyWith(
          StoryCreationInformationState value,
          $Res Function(StoryCreationInformationState) then) =
      _$StoryCreationInformationStateCopyWithImpl<$Res,
          StoryCreationInformationState>;
}

/// @nodoc
class _$StoryCreationInformationStateCopyWithImpl<$Res,
        $Val extends StoryCreationInformationState>
    implements $StoryCreationInformationStateCopyWith<$Res> {
  _$StoryCreationInformationStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$StoryCreationInformationStateInitialImplCopyWith<$Res> {
  factory _$$StoryCreationInformationStateInitialImplCopyWith(
          _$StoryCreationInformationStateInitialImpl value,
          $Res Function(_$StoryCreationInformationStateInitialImpl) then) =
      __$$StoryCreationInformationStateInitialImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int credits});
}

/// @nodoc
class __$$StoryCreationInformationStateInitialImplCopyWithImpl<$Res>
    extends _$StoryCreationInformationStateCopyWithImpl<$Res,
        _$StoryCreationInformationStateInitialImpl>
    implements _$$StoryCreationInformationStateInitialImplCopyWith<$Res> {
  __$$StoryCreationInformationStateInitialImplCopyWithImpl(
      _$StoryCreationInformationStateInitialImpl _value,
      $Res Function(_$StoryCreationInformationStateInitialImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? credits = null,
  }) {
    return _then(_$StoryCreationInformationStateInitialImpl(
      null == credits
          ? _value.credits
          : credits // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$StoryCreationInformationStateInitialImpl
    implements StoryCreationInformationStateInitial {
  const _$StoryCreationInformationStateInitialImpl(this.credits);

  @override
  final int credits;

  @override
  String toString() {
    return 'StoryCreationInformationState.initial(credits: $credits)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryCreationInformationStateInitialImpl &&
            (identical(other.credits, credits) || other.credits == credits));
  }

  @override
  int get hashCode => Object.hash(runtimeType, credits);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StoryCreationInformationStateInitialImplCopyWith<
          _$StoryCreationInformationStateInitialImpl>
      get copyWith => __$$StoryCreationInformationStateInitialImplCopyWithImpl<
          _$StoryCreationInformationStateInitialImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int credits) initial,
    required TResult Function() loading,
    required TResult Function() generating,
    required TResult Function(String message) loaded,
    required TResult Function(StoryModel story) success,
    required TResult Function(String errorMessage) error,
  }) {
    return initial(credits);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int credits)? initial,
    TResult? Function()? loading,
    TResult? Function()? generating,
    TResult? Function(String message)? loaded,
    TResult? Function(StoryModel story)? success,
    TResult? Function(String errorMessage)? error,
  }) {
    return initial?.call(credits);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int credits)? initial,
    TResult Function()? loading,
    TResult Function()? generating,
    TResult Function(String message)? loaded,
    TResult Function(StoryModel story)? success,
    TResult Function(String errorMessage)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(credits);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryCreationInformationStateInitial value)
        initial,
    required TResult Function(StoryCreationInformationStateLoading value)
        loading,
    required TResult Function(StoryCreationInformationStateGenerating value)
        generating,
    required TResult Function(StoryCreationInformationStateLoaded value) loaded,
    required TResult Function(StoryCreationInformationStateSuccess value)
        success,
    required TResult Function(StoryCreationInformationStateError value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryCreationInformationStateInitial value)? initial,
    TResult? Function(StoryCreationInformationStateLoading value)? loading,
    TResult? Function(StoryCreationInformationStateGenerating value)?
        generating,
    TResult? Function(StoryCreationInformationStateLoaded value)? loaded,
    TResult? Function(StoryCreationInformationStateSuccess value)? success,
    TResult? Function(StoryCreationInformationStateError value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryCreationInformationStateInitial value)? initial,
    TResult Function(StoryCreationInformationStateLoading value)? loading,
    TResult Function(StoryCreationInformationStateGenerating value)? generating,
    TResult Function(StoryCreationInformationStateLoaded value)? loaded,
    TResult Function(StoryCreationInformationStateSuccess value)? success,
    TResult Function(StoryCreationInformationStateError value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class StoryCreationInformationStateInitial
    implements StoryCreationInformationState {
  const factory StoryCreationInformationStateInitial(final int credits) =
      _$StoryCreationInformationStateInitialImpl;

  int get credits;
  @JsonKey(ignore: true)
  _$$StoryCreationInformationStateInitialImplCopyWith<
          _$StoryCreationInformationStateInitialImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StoryCreationInformationStateLoadingImplCopyWith<$Res> {
  factory _$$StoryCreationInformationStateLoadingImplCopyWith(
          _$StoryCreationInformationStateLoadingImpl value,
          $Res Function(_$StoryCreationInformationStateLoadingImpl) then) =
      __$$StoryCreationInformationStateLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StoryCreationInformationStateLoadingImplCopyWithImpl<$Res>
    extends _$StoryCreationInformationStateCopyWithImpl<$Res,
        _$StoryCreationInformationStateLoadingImpl>
    implements _$$StoryCreationInformationStateLoadingImplCopyWith<$Res> {
  __$$StoryCreationInformationStateLoadingImplCopyWithImpl(
      _$StoryCreationInformationStateLoadingImpl _value,
      $Res Function(_$StoryCreationInformationStateLoadingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$StoryCreationInformationStateLoadingImpl
    implements StoryCreationInformationStateLoading {
  const _$StoryCreationInformationStateLoadingImpl();

  @override
  String toString() {
    return 'StoryCreationInformationState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryCreationInformationStateLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int credits) initial,
    required TResult Function() loading,
    required TResult Function() generating,
    required TResult Function(String message) loaded,
    required TResult Function(StoryModel story) success,
    required TResult Function(String errorMessage) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int credits)? initial,
    TResult? Function()? loading,
    TResult? Function()? generating,
    TResult? Function(String message)? loaded,
    TResult? Function(StoryModel story)? success,
    TResult? Function(String errorMessage)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int credits)? initial,
    TResult Function()? loading,
    TResult Function()? generating,
    TResult Function(String message)? loaded,
    TResult Function(StoryModel story)? success,
    TResult Function(String errorMessage)? error,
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
    required TResult Function(StoryCreationInformationStateInitial value)
        initial,
    required TResult Function(StoryCreationInformationStateLoading value)
        loading,
    required TResult Function(StoryCreationInformationStateGenerating value)
        generating,
    required TResult Function(StoryCreationInformationStateLoaded value) loaded,
    required TResult Function(StoryCreationInformationStateSuccess value)
        success,
    required TResult Function(StoryCreationInformationStateError value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryCreationInformationStateInitial value)? initial,
    TResult? Function(StoryCreationInformationStateLoading value)? loading,
    TResult? Function(StoryCreationInformationStateGenerating value)?
        generating,
    TResult? Function(StoryCreationInformationStateLoaded value)? loaded,
    TResult? Function(StoryCreationInformationStateSuccess value)? success,
    TResult? Function(StoryCreationInformationStateError value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryCreationInformationStateInitial value)? initial,
    TResult Function(StoryCreationInformationStateLoading value)? loading,
    TResult Function(StoryCreationInformationStateGenerating value)? generating,
    TResult Function(StoryCreationInformationStateLoaded value)? loaded,
    TResult Function(StoryCreationInformationStateSuccess value)? success,
    TResult Function(StoryCreationInformationStateError value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class StoryCreationInformationStateLoading
    implements StoryCreationInformationState {
  const factory StoryCreationInformationStateLoading() =
      _$StoryCreationInformationStateLoadingImpl;
}

/// @nodoc
abstract class _$$StoryCreationInformationStateGeneratingImplCopyWith<$Res> {
  factory _$$StoryCreationInformationStateGeneratingImplCopyWith(
          _$StoryCreationInformationStateGeneratingImpl value,
          $Res Function(_$StoryCreationInformationStateGeneratingImpl) then) =
      __$$StoryCreationInformationStateGeneratingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StoryCreationInformationStateGeneratingImplCopyWithImpl<$Res>
    extends _$StoryCreationInformationStateCopyWithImpl<$Res,
        _$StoryCreationInformationStateGeneratingImpl>
    implements _$$StoryCreationInformationStateGeneratingImplCopyWith<$Res> {
  __$$StoryCreationInformationStateGeneratingImplCopyWithImpl(
      _$StoryCreationInformationStateGeneratingImpl _value,
      $Res Function(_$StoryCreationInformationStateGeneratingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$StoryCreationInformationStateGeneratingImpl
    implements StoryCreationInformationStateGenerating {
  const _$StoryCreationInformationStateGeneratingImpl();

  @override
  String toString() {
    return 'StoryCreationInformationState.generating()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryCreationInformationStateGeneratingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int credits) initial,
    required TResult Function() loading,
    required TResult Function() generating,
    required TResult Function(String message) loaded,
    required TResult Function(StoryModel story) success,
    required TResult Function(String errorMessage) error,
  }) {
    return generating();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int credits)? initial,
    TResult? Function()? loading,
    TResult? Function()? generating,
    TResult? Function(String message)? loaded,
    TResult? Function(StoryModel story)? success,
    TResult? Function(String errorMessage)? error,
  }) {
    return generating?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int credits)? initial,
    TResult Function()? loading,
    TResult Function()? generating,
    TResult Function(String message)? loaded,
    TResult Function(StoryModel story)? success,
    TResult Function(String errorMessage)? error,
    required TResult orElse(),
  }) {
    if (generating != null) {
      return generating();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryCreationInformationStateInitial value)
        initial,
    required TResult Function(StoryCreationInformationStateLoading value)
        loading,
    required TResult Function(StoryCreationInformationStateGenerating value)
        generating,
    required TResult Function(StoryCreationInformationStateLoaded value) loaded,
    required TResult Function(StoryCreationInformationStateSuccess value)
        success,
    required TResult Function(StoryCreationInformationStateError value) error,
  }) {
    return generating(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryCreationInformationStateInitial value)? initial,
    TResult? Function(StoryCreationInformationStateLoading value)? loading,
    TResult? Function(StoryCreationInformationStateGenerating value)?
        generating,
    TResult? Function(StoryCreationInformationStateLoaded value)? loaded,
    TResult? Function(StoryCreationInformationStateSuccess value)? success,
    TResult? Function(StoryCreationInformationStateError value)? error,
  }) {
    return generating?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryCreationInformationStateInitial value)? initial,
    TResult Function(StoryCreationInformationStateLoading value)? loading,
    TResult Function(StoryCreationInformationStateGenerating value)? generating,
    TResult Function(StoryCreationInformationStateLoaded value)? loaded,
    TResult Function(StoryCreationInformationStateSuccess value)? success,
    TResult Function(StoryCreationInformationStateError value)? error,
    required TResult orElse(),
  }) {
    if (generating != null) {
      return generating(this);
    }
    return orElse();
  }
}

abstract class StoryCreationInformationStateGenerating
    implements StoryCreationInformationState {
  const factory StoryCreationInformationStateGenerating() =
      _$StoryCreationInformationStateGeneratingImpl;
}

/// @nodoc
abstract class _$$StoryCreationInformationStateLoadedImplCopyWith<$Res> {
  factory _$$StoryCreationInformationStateLoadedImplCopyWith(
          _$StoryCreationInformationStateLoadedImpl value,
          $Res Function(_$StoryCreationInformationStateLoadedImpl) then) =
      __$$StoryCreationInformationStateLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$StoryCreationInformationStateLoadedImplCopyWithImpl<$Res>
    extends _$StoryCreationInformationStateCopyWithImpl<$Res,
        _$StoryCreationInformationStateLoadedImpl>
    implements _$$StoryCreationInformationStateLoadedImplCopyWith<$Res> {
  __$$StoryCreationInformationStateLoadedImplCopyWithImpl(
      _$StoryCreationInformationStateLoadedImpl _value,
      $Res Function(_$StoryCreationInformationStateLoadedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$StoryCreationInformationStateLoadedImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$StoryCreationInformationStateLoadedImpl
    implements StoryCreationInformationStateLoaded {
  const _$StoryCreationInformationStateLoadedImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'StoryCreationInformationState.loaded(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryCreationInformationStateLoadedImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StoryCreationInformationStateLoadedImplCopyWith<
          _$StoryCreationInformationStateLoadedImpl>
      get copyWith => __$$StoryCreationInformationStateLoadedImplCopyWithImpl<
          _$StoryCreationInformationStateLoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int credits) initial,
    required TResult Function() loading,
    required TResult Function() generating,
    required TResult Function(String message) loaded,
    required TResult Function(StoryModel story) success,
    required TResult Function(String errorMessage) error,
  }) {
    return loaded(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int credits)? initial,
    TResult? Function()? loading,
    TResult? Function()? generating,
    TResult? Function(String message)? loaded,
    TResult? Function(StoryModel story)? success,
    TResult? Function(String errorMessage)? error,
  }) {
    return loaded?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int credits)? initial,
    TResult Function()? loading,
    TResult Function()? generating,
    TResult Function(String message)? loaded,
    TResult Function(StoryModel story)? success,
    TResult Function(String errorMessage)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryCreationInformationStateInitial value)
        initial,
    required TResult Function(StoryCreationInformationStateLoading value)
        loading,
    required TResult Function(StoryCreationInformationStateGenerating value)
        generating,
    required TResult Function(StoryCreationInformationStateLoaded value) loaded,
    required TResult Function(StoryCreationInformationStateSuccess value)
        success,
    required TResult Function(StoryCreationInformationStateError value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryCreationInformationStateInitial value)? initial,
    TResult? Function(StoryCreationInformationStateLoading value)? loading,
    TResult? Function(StoryCreationInformationStateGenerating value)?
        generating,
    TResult? Function(StoryCreationInformationStateLoaded value)? loaded,
    TResult? Function(StoryCreationInformationStateSuccess value)? success,
    TResult? Function(StoryCreationInformationStateError value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryCreationInformationStateInitial value)? initial,
    TResult Function(StoryCreationInformationStateLoading value)? loading,
    TResult Function(StoryCreationInformationStateGenerating value)? generating,
    TResult Function(StoryCreationInformationStateLoaded value)? loaded,
    TResult Function(StoryCreationInformationStateSuccess value)? success,
    TResult Function(StoryCreationInformationStateError value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class StoryCreationInformationStateLoaded
    implements StoryCreationInformationState {
  const factory StoryCreationInformationStateLoaded(final String message) =
      _$StoryCreationInformationStateLoadedImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$StoryCreationInformationStateLoadedImplCopyWith<
          _$StoryCreationInformationStateLoadedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StoryCreationInformationStateSuccessImplCopyWith<$Res> {
  factory _$$StoryCreationInformationStateSuccessImplCopyWith(
          _$StoryCreationInformationStateSuccessImpl value,
          $Res Function(_$StoryCreationInformationStateSuccessImpl) then) =
      __$$StoryCreationInformationStateSuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call({StoryModel story});
}

/// @nodoc
class __$$StoryCreationInformationStateSuccessImplCopyWithImpl<$Res>
    extends _$StoryCreationInformationStateCopyWithImpl<$Res,
        _$StoryCreationInformationStateSuccessImpl>
    implements _$$StoryCreationInformationStateSuccessImplCopyWith<$Res> {
  __$$StoryCreationInformationStateSuccessImplCopyWithImpl(
      _$StoryCreationInformationStateSuccessImpl _value,
      $Res Function(_$StoryCreationInformationStateSuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? story = null,
  }) {
    return _then(_$StoryCreationInformationStateSuccessImpl(
      null == story
          ? _value.story
          : story // ignore: cast_nullable_to_non_nullable
              as StoryModel,
    ));
  }
}

/// @nodoc

class _$StoryCreationInformationStateSuccessImpl
    implements StoryCreationInformationStateSuccess {
  const _$StoryCreationInformationStateSuccessImpl(this.story);

  @override
  final StoryModel story;

  @override
  String toString() {
    return 'StoryCreationInformationState.success(story: $story)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryCreationInformationStateSuccessImpl &&
            (identical(other.story, story) || other.story == story));
  }

  @override
  int get hashCode => Object.hash(runtimeType, story);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StoryCreationInformationStateSuccessImplCopyWith<
          _$StoryCreationInformationStateSuccessImpl>
      get copyWith => __$$StoryCreationInformationStateSuccessImplCopyWithImpl<
          _$StoryCreationInformationStateSuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int credits) initial,
    required TResult Function() loading,
    required TResult Function() generating,
    required TResult Function(String message) loaded,
    required TResult Function(StoryModel story) success,
    required TResult Function(String errorMessage) error,
  }) {
    return success(story);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int credits)? initial,
    TResult? Function()? loading,
    TResult? Function()? generating,
    TResult? Function(String message)? loaded,
    TResult? Function(StoryModel story)? success,
    TResult? Function(String errorMessage)? error,
  }) {
    return success?.call(story);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int credits)? initial,
    TResult Function()? loading,
    TResult Function()? generating,
    TResult Function(String message)? loaded,
    TResult Function(StoryModel story)? success,
    TResult Function(String errorMessage)? error,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(story);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryCreationInformationStateInitial value)
        initial,
    required TResult Function(StoryCreationInformationStateLoading value)
        loading,
    required TResult Function(StoryCreationInformationStateGenerating value)
        generating,
    required TResult Function(StoryCreationInformationStateLoaded value) loaded,
    required TResult Function(StoryCreationInformationStateSuccess value)
        success,
    required TResult Function(StoryCreationInformationStateError value) error,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryCreationInformationStateInitial value)? initial,
    TResult? Function(StoryCreationInformationStateLoading value)? loading,
    TResult? Function(StoryCreationInformationStateGenerating value)?
        generating,
    TResult? Function(StoryCreationInformationStateLoaded value)? loaded,
    TResult? Function(StoryCreationInformationStateSuccess value)? success,
    TResult? Function(StoryCreationInformationStateError value)? error,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryCreationInformationStateInitial value)? initial,
    TResult Function(StoryCreationInformationStateLoading value)? loading,
    TResult Function(StoryCreationInformationStateGenerating value)? generating,
    TResult Function(StoryCreationInformationStateLoaded value)? loaded,
    TResult Function(StoryCreationInformationStateSuccess value)? success,
    TResult Function(StoryCreationInformationStateError value)? error,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class StoryCreationInformationStateSuccess
    implements StoryCreationInformationState {
  const factory StoryCreationInformationStateSuccess(final StoryModel story) =
      _$StoryCreationInformationStateSuccessImpl;

  StoryModel get story;
  @JsonKey(ignore: true)
  _$$StoryCreationInformationStateSuccessImplCopyWith<
          _$StoryCreationInformationStateSuccessImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StoryCreationInformationStateErrorImplCopyWith<$Res> {
  factory _$$StoryCreationInformationStateErrorImplCopyWith(
          _$StoryCreationInformationStateErrorImpl value,
          $Res Function(_$StoryCreationInformationStateErrorImpl) then) =
      __$$StoryCreationInformationStateErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String errorMessage});
}

/// @nodoc
class __$$StoryCreationInformationStateErrorImplCopyWithImpl<$Res>
    extends _$StoryCreationInformationStateCopyWithImpl<$Res,
        _$StoryCreationInformationStateErrorImpl>
    implements _$$StoryCreationInformationStateErrorImplCopyWith<$Res> {
  __$$StoryCreationInformationStateErrorImplCopyWithImpl(
      _$StoryCreationInformationStateErrorImpl _value,
      $Res Function(_$StoryCreationInformationStateErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? errorMessage = null,
  }) {
    return _then(_$StoryCreationInformationStateErrorImpl(
      null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$StoryCreationInformationStateErrorImpl
    implements StoryCreationInformationStateError {
  const _$StoryCreationInformationStateErrorImpl(this.errorMessage);

  @override
  final String errorMessage;

  @override
  String toString() {
    return 'StoryCreationInformationState.error(errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryCreationInformationStateErrorImpl &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, errorMessage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StoryCreationInformationStateErrorImplCopyWith<
          _$StoryCreationInformationStateErrorImpl>
      get copyWith => __$$StoryCreationInformationStateErrorImplCopyWithImpl<
          _$StoryCreationInformationStateErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int credits) initial,
    required TResult Function() loading,
    required TResult Function() generating,
    required TResult Function(String message) loaded,
    required TResult Function(StoryModel story) success,
    required TResult Function(String errorMessage) error,
  }) {
    return error(errorMessage);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int credits)? initial,
    TResult? Function()? loading,
    TResult? Function()? generating,
    TResult? Function(String message)? loaded,
    TResult? Function(StoryModel story)? success,
    TResult? Function(String errorMessage)? error,
  }) {
    return error?.call(errorMessage);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int credits)? initial,
    TResult Function()? loading,
    TResult Function()? generating,
    TResult Function(String message)? loaded,
    TResult Function(StoryModel story)? success,
    TResult Function(String errorMessage)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(errorMessage);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryCreationInformationStateInitial value)
        initial,
    required TResult Function(StoryCreationInformationStateLoading value)
        loading,
    required TResult Function(StoryCreationInformationStateGenerating value)
        generating,
    required TResult Function(StoryCreationInformationStateLoaded value) loaded,
    required TResult Function(StoryCreationInformationStateSuccess value)
        success,
    required TResult Function(StoryCreationInformationStateError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryCreationInformationStateInitial value)? initial,
    TResult? Function(StoryCreationInformationStateLoading value)? loading,
    TResult? Function(StoryCreationInformationStateGenerating value)?
        generating,
    TResult? Function(StoryCreationInformationStateLoaded value)? loaded,
    TResult? Function(StoryCreationInformationStateSuccess value)? success,
    TResult? Function(StoryCreationInformationStateError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryCreationInformationStateInitial value)? initial,
    TResult Function(StoryCreationInformationStateLoading value)? loading,
    TResult Function(StoryCreationInformationStateGenerating value)? generating,
    TResult Function(StoryCreationInformationStateLoaded value)? loaded,
    TResult Function(StoryCreationInformationStateSuccess value)? success,
    TResult Function(StoryCreationInformationStateError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class StoryCreationInformationStateError
    implements StoryCreationInformationState {
  const factory StoryCreationInformationStateError(final String errorMessage) =
      _$StoryCreationInformationStateErrorImpl;

  String get errorMessage;
  @JsonKey(ignore: true)
  _$$StoryCreationInformationStateErrorImplCopyWith<
          _$StoryCreationInformationStateErrorImpl>
      get copyWith => throw _privateConstructorUsedError;
}
