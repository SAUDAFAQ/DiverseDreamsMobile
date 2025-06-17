// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'story_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$StoryDetailState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(List<String> paragraphs, int currentIndex,
            String? imageUrl, bool isAudioSetupDone, Uint8List? pdfBytes)
        loaded,
    required TResult Function(String message) error,
    required TResult Function() unauthenticated,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(List<String> paragraphs, int currentIndex,
            String? imageUrl, bool isAudioSetupDone, Uint8List? pdfBytes)?
        loaded,
    TResult? Function(String message)? error,
    TResult? Function()? unauthenticated,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(List<String> paragraphs, int currentIndex,
            String? imageUrl, bool isAudioSetupDone, Uint8List? pdfBytes)?
        loaded,
    TResult Function(String message)? error,
    TResult Function()? unauthenticated,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryDetailStateLoading value) loading,
    required TResult Function(StoryDetailStateLoaded value) loaded,
    required TResult Function(StoryDetailStateError value) error,
    required TResult Function(StoryDetailStateUnauthenticated value)
        unauthenticated,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryDetailStateLoading value)? loading,
    TResult? Function(StoryDetailStateLoaded value)? loaded,
    TResult? Function(StoryDetailStateError value)? error,
    TResult? Function(StoryDetailStateUnauthenticated value)? unauthenticated,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryDetailStateLoading value)? loading,
    TResult Function(StoryDetailStateLoaded value)? loaded,
    TResult Function(StoryDetailStateError value)? error,
    TResult Function(StoryDetailStateUnauthenticated value)? unauthenticated,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoryDetailStateCopyWith<$Res> {
  factory $StoryDetailStateCopyWith(
          StoryDetailState value, $Res Function(StoryDetailState) then) =
      _$StoryDetailStateCopyWithImpl<$Res, StoryDetailState>;
}

/// @nodoc
class _$StoryDetailStateCopyWithImpl<$Res, $Val extends StoryDetailState>
    implements $StoryDetailStateCopyWith<$Res> {
  _$StoryDetailStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$StoryDetailStateLoadingImplCopyWith<$Res> {
  factory _$$StoryDetailStateLoadingImplCopyWith(
          _$StoryDetailStateLoadingImpl value,
          $Res Function(_$StoryDetailStateLoadingImpl) then) =
      __$$StoryDetailStateLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StoryDetailStateLoadingImplCopyWithImpl<$Res>
    extends _$StoryDetailStateCopyWithImpl<$Res, _$StoryDetailStateLoadingImpl>
    implements _$$StoryDetailStateLoadingImplCopyWith<$Res> {
  __$$StoryDetailStateLoadingImplCopyWithImpl(
      _$StoryDetailStateLoadingImpl _value,
      $Res Function(_$StoryDetailStateLoadingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$StoryDetailStateLoadingImpl implements StoryDetailStateLoading {
  const _$StoryDetailStateLoadingImpl();

  @override
  String toString() {
    return 'StoryDetailState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryDetailStateLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(List<String> paragraphs, int currentIndex,
            String? imageUrl, bool isAudioSetupDone, Uint8List? pdfBytes)
        loaded,
    required TResult Function(String message) error,
    required TResult Function() unauthenticated,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(List<String> paragraphs, int currentIndex,
            String? imageUrl, bool isAudioSetupDone, Uint8List? pdfBytes)?
        loaded,
    TResult? Function(String message)? error,
    TResult? Function()? unauthenticated,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(List<String> paragraphs, int currentIndex,
            String? imageUrl, bool isAudioSetupDone, Uint8List? pdfBytes)?
        loaded,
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
    required TResult Function(StoryDetailStateLoading value) loading,
    required TResult Function(StoryDetailStateLoaded value) loaded,
    required TResult Function(StoryDetailStateError value) error,
    required TResult Function(StoryDetailStateUnauthenticated value)
        unauthenticated,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryDetailStateLoading value)? loading,
    TResult? Function(StoryDetailStateLoaded value)? loaded,
    TResult? Function(StoryDetailStateError value)? error,
    TResult? Function(StoryDetailStateUnauthenticated value)? unauthenticated,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryDetailStateLoading value)? loading,
    TResult Function(StoryDetailStateLoaded value)? loaded,
    TResult Function(StoryDetailStateError value)? error,
    TResult Function(StoryDetailStateUnauthenticated value)? unauthenticated,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class StoryDetailStateLoading implements StoryDetailState {
  const factory StoryDetailStateLoading() = _$StoryDetailStateLoadingImpl;
}

/// @nodoc
abstract class _$$StoryDetailStateLoadedImplCopyWith<$Res> {
  factory _$$StoryDetailStateLoadedImplCopyWith(
          _$StoryDetailStateLoadedImpl value,
          $Res Function(_$StoryDetailStateLoadedImpl) then) =
      __$$StoryDetailStateLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {List<String> paragraphs,
      int currentIndex,
      String? imageUrl,
      bool isAudioSetupDone,
      Uint8List? pdfBytes});
}

/// @nodoc
class __$$StoryDetailStateLoadedImplCopyWithImpl<$Res>
    extends _$StoryDetailStateCopyWithImpl<$Res, _$StoryDetailStateLoadedImpl>
    implements _$$StoryDetailStateLoadedImplCopyWith<$Res> {
  __$$StoryDetailStateLoadedImplCopyWithImpl(
      _$StoryDetailStateLoadedImpl _value,
      $Res Function(_$StoryDetailStateLoadedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? paragraphs = null,
    Object? currentIndex = null,
    Object? imageUrl = freezed,
    Object? isAudioSetupDone = null,
    Object? pdfBytes = freezed,
  }) {
    return _then(_$StoryDetailStateLoadedImpl(
      paragraphs: null == paragraphs
          ? _value._paragraphs
          : paragraphs // ignore: cast_nullable_to_non_nullable
              as List<String>,
      currentIndex: null == currentIndex
          ? _value.currentIndex
          : currentIndex // ignore: cast_nullable_to_non_nullable
              as int,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isAudioSetupDone: null == isAudioSetupDone
          ? _value.isAudioSetupDone
          : isAudioSetupDone // ignore: cast_nullable_to_non_nullable
              as bool,
      pdfBytes: freezed == pdfBytes
          ? _value.pdfBytes
          : pdfBytes // ignore: cast_nullable_to_non_nullable
              as Uint8List?,
    ));
  }
}

/// @nodoc

class _$StoryDetailStateLoadedImpl implements StoryDetailStateLoaded {
  const _$StoryDetailStateLoadedImpl(
      {required final List<String> paragraphs,
      required this.currentIndex,
      this.imageUrl,
      this.isAudioSetupDone = false,
      this.pdfBytes})
      : _paragraphs = paragraphs;

  final List<String> _paragraphs;
  @override
  List<String> get paragraphs {
    if (_paragraphs is EqualUnmodifiableListView) return _paragraphs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_paragraphs);
  }

  @override
  final int currentIndex;
  @override
  final String? imageUrl;
  @override
  @JsonKey()
  final bool isAudioSetupDone;
  @override
  final Uint8List? pdfBytes;

  @override
  String toString() {
    return 'StoryDetailState.loaded(paragraphs: $paragraphs, currentIndex: $currentIndex, imageUrl: $imageUrl, isAudioSetupDone: $isAudioSetupDone, pdfBytes: $pdfBytes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryDetailStateLoadedImpl &&
            const DeepCollectionEquality()
                .equals(other._paragraphs, _paragraphs) &&
            (identical(other.currentIndex, currentIndex) ||
                other.currentIndex == currentIndex) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.isAudioSetupDone, isAudioSetupDone) ||
                other.isAudioSetupDone == isAudioSetupDone) &&
            const DeepCollectionEquality().equals(other.pdfBytes, pdfBytes));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_paragraphs),
      currentIndex,
      imageUrl,
      isAudioSetupDone,
      const DeepCollectionEquality().hash(pdfBytes));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StoryDetailStateLoadedImplCopyWith<_$StoryDetailStateLoadedImpl>
      get copyWith => __$$StoryDetailStateLoadedImplCopyWithImpl<
          _$StoryDetailStateLoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(List<String> paragraphs, int currentIndex,
            String? imageUrl, bool isAudioSetupDone, Uint8List? pdfBytes)
        loaded,
    required TResult Function(String message) error,
    required TResult Function() unauthenticated,
  }) {
    return loaded(
        paragraphs, currentIndex, imageUrl, isAudioSetupDone, pdfBytes);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(List<String> paragraphs, int currentIndex,
            String? imageUrl, bool isAudioSetupDone, Uint8List? pdfBytes)?
        loaded,
    TResult? Function(String message)? error,
    TResult? Function()? unauthenticated,
  }) {
    return loaded?.call(
        paragraphs, currentIndex, imageUrl, isAudioSetupDone, pdfBytes);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(List<String> paragraphs, int currentIndex,
            String? imageUrl, bool isAudioSetupDone, Uint8List? pdfBytes)?
        loaded,
    TResult Function(String message)? error,
    TResult Function()? unauthenticated,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(
          paragraphs, currentIndex, imageUrl, isAudioSetupDone, pdfBytes);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryDetailStateLoading value) loading,
    required TResult Function(StoryDetailStateLoaded value) loaded,
    required TResult Function(StoryDetailStateError value) error,
    required TResult Function(StoryDetailStateUnauthenticated value)
        unauthenticated,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryDetailStateLoading value)? loading,
    TResult? Function(StoryDetailStateLoaded value)? loaded,
    TResult? Function(StoryDetailStateError value)? error,
    TResult? Function(StoryDetailStateUnauthenticated value)? unauthenticated,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryDetailStateLoading value)? loading,
    TResult Function(StoryDetailStateLoaded value)? loaded,
    TResult Function(StoryDetailStateError value)? error,
    TResult Function(StoryDetailStateUnauthenticated value)? unauthenticated,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class StoryDetailStateLoaded implements StoryDetailState {
  const factory StoryDetailStateLoaded(
      {required final List<String> paragraphs,
      required final int currentIndex,
      final String? imageUrl,
      final bool isAudioSetupDone,
      final Uint8List? pdfBytes}) = _$StoryDetailStateLoadedImpl;

  List<String> get paragraphs;
  int get currentIndex;
  String? get imageUrl;
  bool get isAudioSetupDone;
  Uint8List? get pdfBytes;
  @JsonKey(ignore: true)
  _$$StoryDetailStateLoadedImplCopyWith<_$StoryDetailStateLoadedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StoryDetailStateErrorImplCopyWith<$Res> {
  factory _$$StoryDetailStateErrorImplCopyWith(
          _$StoryDetailStateErrorImpl value,
          $Res Function(_$StoryDetailStateErrorImpl) then) =
      __$$StoryDetailStateErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$StoryDetailStateErrorImplCopyWithImpl<$Res>
    extends _$StoryDetailStateCopyWithImpl<$Res, _$StoryDetailStateErrorImpl>
    implements _$$StoryDetailStateErrorImplCopyWith<$Res> {
  __$$StoryDetailStateErrorImplCopyWithImpl(_$StoryDetailStateErrorImpl _value,
      $Res Function(_$StoryDetailStateErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$StoryDetailStateErrorImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$StoryDetailStateErrorImpl implements StoryDetailStateError {
  const _$StoryDetailStateErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'StoryDetailState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryDetailStateErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StoryDetailStateErrorImplCopyWith<_$StoryDetailStateErrorImpl>
      get copyWith => __$$StoryDetailStateErrorImplCopyWithImpl<
          _$StoryDetailStateErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(List<String> paragraphs, int currentIndex,
            String? imageUrl, bool isAudioSetupDone, Uint8List? pdfBytes)
        loaded,
    required TResult Function(String message) error,
    required TResult Function() unauthenticated,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(List<String> paragraphs, int currentIndex,
            String? imageUrl, bool isAudioSetupDone, Uint8List? pdfBytes)?
        loaded,
    TResult? Function(String message)? error,
    TResult? Function()? unauthenticated,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(List<String> paragraphs, int currentIndex,
            String? imageUrl, bool isAudioSetupDone, Uint8List? pdfBytes)?
        loaded,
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
    required TResult Function(StoryDetailStateLoading value) loading,
    required TResult Function(StoryDetailStateLoaded value) loaded,
    required TResult Function(StoryDetailStateError value) error,
    required TResult Function(StoryDetailStateUnauthenticated value)
        unauthenticated,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryDetailStateLoading value)? loading,
    TResult? Function(StoryDetailStateLoaded value)? loaded,
    TResult? Function(StoryDetailStateError value)? error,
    TResult? Function(StoryDetailStateUnauthenticated value)? unauthenticated,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryDetailStateLoading value)? loading,
    TResult Function(StoryDetailStateLoaded value)? loaded,
    TResult Function(StoryDetailStateError value)? error,
    TResult Function(StoryDetailStateUnauthenticated value)? unauthenticated,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class StoryDetailStateError implements StoryDetailState {
  const factory StoryDetailStateError(final String message) =
      _$StoryDetailStateErrorImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$StoryDetailStateErrorImplCopyWith<_$StoryDetailStateErrorImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StoryDetailStateUnauthenticatedImplCopyWith<$Res> {
  factory _$$StoryDetailStateUnauthenticatedImplCopyWith(
          _$StoryDetailStateUnauthenticatedImpl value,
          $Res Function(_$StoryDetailStateUnauthenticatedImpl) then) =
      __$$StoryDetailStateUnauthenticatedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StoryDetailStateUnauthenticatedImplCopyWithImpl<$Res>
    extends _$StoryDetailStateCopyWithImpl<$Res,
        _$StoryDetailStateUnauthenticatedImpl>
    implements _$$StoryDetailStateUnauthenticatedImplCopyWith<$Res> {
  __$$StoryDetailStateUnauthenticatedImplCopyWithImpl(
      _$StoryDetailStateUnauthenticatedImpl _value,
      $Res Function(_$StoryDetailStateUnauthenticatedImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$StoryDetailStateUnauthenticatedImpl
    implements StoryDetailStateUnauthenticated {
  const _$StoryDetailStateUnauthenticatedImpl();

  @override
  String toString() {
    return 'StoryDetailState.unauthenticated()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryDetailStateUnauthenticatedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(List<String> paragraphs, int currentIndex,
            String? imageUrl, bool isAudioSetupDone, Uint8List? pdfBytes)
        loaded,
    required TResult Function(String message) error,
    required TResult Function() unauthenticated,
  }) {
    return unauthenticated();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(List<String> paragraphs, int currentIndex,
            String? imageUrl, bool isAudioSetupDone, Uint8List? pdfBytes)?
        loaded,
    TResult? Function(String message)? error,
    TResult? Function()? unauthenticated,
  }) {
    return unauthenticated?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(List<String> paragraphs, int currentIndex,
            String? imageUrl, bool isAudioSetupDone, Uint8List? pdfBytes)?
        loaded,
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
    required TResult Function(StoryDetailStateLoading value) loading,
    required TResult Function(StoryDetailStateLoaded value) loaded,
    required TResult Function(StoryDetailStateError value) error,
    required TResult Function(StoryDetailStateUnauthenticated value)
        unauthenticated,
  }) {
    return unauthenticated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryDetailStateLoading value)? loading,
    TResult? Function(StoryDetailStateLoaded value)? loaded,
    TResult? Function(StoryDetailStateError value)? error,
    TResult? Function(StoryDetailStateUnauthenticated value)? unauthenticated,
  }) {
    return unauthenticated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryDetailStateLoading value)? loading,
    TResult Function(StoryDetailStateLoaded value)? loaded,
    TResult Function(StoryDetailStateError value)? error,
    TResult Function(StoryDetailStateUnauthenticated value)? unauthenticated,
    required TResult orElse(),
  }) {
    if (unauthenticated != null) {
      return unauthenticated(this);
    }
    return orElse();
  }
}

abstract class StoryDetailStateUnauthenticated implements StoryDetailState {
  const factory StoryDetailStateUnauthenticated() =
      _$StoryDetailStateUnauthenticatedImpl;
}
