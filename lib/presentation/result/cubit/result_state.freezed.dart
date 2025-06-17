// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'result_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ResultState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() audioReady,
    required TResult Function(String message) error,
    required TResult Function(String checkoutUrl) printReady,
    required TResult Function() pdfDownloaded,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? audioReady,
    TResult? Function(String message)? error,
    TResult? Function(String checkoutUrl)? printReady,
    TResult? Function()? pdfDownloaded,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? audioReady,
    TResult Function(String message)? error,
    TResult Function(String checkoutUrl)? printReady,
    TResult Function()? pdfDownloaded,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ResultInitial value) initial,
    required TResult Function(ResultLoading value) loading,
    required TResult Function(ResultAudioReady value) audioReady,
    required TResult Function(ResultError value) error,
    required TResult Function(ResultPrintReady value) printReady,
    required TResult Function(ResultPdfDownloaded value) pdfDownloaded,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ResultInitial value)? initial,
    TResult? Function(ResultLoading value)? loading,
    TResult? Function(ResultAudioReady value)? audioReady,
    TResult? Function(ResultError value)? error,
    TResult? Function(ResultPrintReady value)? printReady,
    TResult? Function(ResultPdfDownloaded value)? pdfDownloaded,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ResultInitial value)? initial,
    TResult Function(ResultLoading value)? loading,
    TResult Function(ResultAudioReady value)? audioReady,
    TResult Function(ResultError value)? error,
    TResult Function(ResultPrintReady value)? printReady,
    TResult Function(ResultPdfDownloaded value)? pdfDownloaded,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ResultStateCopyWith<$Res> {
  factory $ResultStateCopyWith(
          ResultState value, $Res Function(ResultState) then) =
      _$ResultStateCopyWithImpl<$Res, ResultState>;
}

/// @nodoc
class _$ResultStateCopyWithImpl<$Res, $Val extends ResultState>
    implements $ResultStateCopyWith<$Res> {
  _$ResultStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$ResultInitialImplCopyWith<$Res> {
  factory _$$ResultInitialImplCopyWith(
          _$ResultInitialImpl value, $Res Function(_$ResultInitialImpl) then) =
      __$$ResultInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ResultInitialImplCopyWithImpl<$Res>
    extends _$ResultStateCopyWithImpl<$Res, _$ResultInitialImpl>
    implements _$$ResultInitialImplCopyWith<$Res> {
  __$$ResultInitialImplCopyWithImpl(
      _$ResultInitialImpl _value, $Res Function(_$ResultInitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ResultInitialImpl implements ResultInitial {
  const _$ResultInitialImpl();

  @override
  String toString() {
    return 'ResultState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ResultInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() audioReady,
    required TResult Function(String message) error,
    required TResult Function(String checkoutUrl) printReady,
    required TResult Function() pdfDownloaded,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? audioReady,
    TResult? Function(String message)? error,
    TResult? Function(String checkoutUrl)? printReady,
    TResult? Function()? pdfDownloaded,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? audioReady,
    TResult Function(String message)? error,
    TResult Function(String checkoutUrl)? printReady,
    TResult Function()? pdfDownloaded,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ResultInitial value) initial,
    required TResult Function(ResultLoading value) loading,
    required TResult Function(ResultAudioReady value) audioReady,
    required TResult Function(ResultError value) error,
    required TResult Function(ResultPrintReady value) printReady,
    required TResult Function(ResultPdfDownloaded value) pdfDownloaded,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ResultInitial value)? initial,
    TResult? Function(ResultLoading value)? loading,
    TResult? Function(ResultAudioReady value)? audioReady,
    TResult? Function(ResultError value)? error,
    TResult? Function(ResultPrintReady value)? printReady,
    TResult? Function(ResultPdfDownloaded value)? pdfDownloaded,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ResultInitial value)? initial,
    TResult Function(ResultLoading value)? loading,
    TResult Function(ResultAudioReady value)? audioReady,
    TResult Function(ResultError value)? error,
    TResult Function(ResultPrintReady value)? printReady,
    TResult Function(ResultPdfDownloaded value)? pdfDownloaded,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class ResultInitial implements ResultState {
  const factory ResultInitial() = _$ResultInitialImpl;
}

/// @nodoc
abstract class _$$ResultLoadingImplCopyWith<$Res> {
  factory _$$ResultLoadingImplCopyWith(
          _$ResultLoadingImpl value, $Res Function(_$ResultLoadingImpl) then) =
      __$$ResultLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ResultLoadingImplCopyWithImpl<$Res>
    extends _$ResultStateCopyWithImpl<$Res, _$ResultLoadingImpl>
    implements _$$ResultLoadingImplCopyWith<$Res> {
  __$$ResultLoadingImplCopyWithImpl(
      _$ResultLoadingImpl _value, $Res Function(_$ResultLoadingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ResultLoadingImpl implements ResultLoading {
  const _$ResultLoadingImpl();

  @override
  String toString() {
    return 'ResultState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ResultLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() audioReady,
    required TResult Function(String message) error,
    required TResult Function(String checkoutUrl) printReady,
    required TResult Function() pdfDownloaded,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? audioReady,
    TResult? Function(String message)? error,
    TResult? Function(String checkoutUrl)? printReady,
    TResult? Function()? pdfDownloaded,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? audioReady,
    TResult Function(String message)? error,
    TResult Function(String checkoutUrl)? printReady,
    TResult Function()? pdfDownloaded,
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
    required TResult Function(ResultInitial value) initial,
    required TResult Function(ResultLoading value) loading,
    required TResult Function(ResultAudioReady value) audioReady,
    required TResult Function(ResultError value) error,
    required TResult Function(ResultPrintReady value) printReady,
    required TResult Function(ResultPdfDownloaded value) pdfDownloaded,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ResultInitial value)? initial,
    TResult? Function(ResultLoading value)? loading,
    TResult? Function(ResultAudioReady value)? audioReady,
    TResult? Function(ResultError value)? error,
    TResult? Function(ResultPrintReady value)? printReady,
    TResult? Function(ResultPdfDownloaded value)? pdfDownloaded,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ResultInitial value)? initial,
    TResult Function(ResultLoading value)? loading,
    TResult Function(ResultAudioReady value)? audioReady,
    TResult Function(ResultError value)? error,
    TResult Function(ResultPrintReady value)? printReady,
    TResult Function(ResultPdfDownloaded value)? pdfDownloaded,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class ResultLoading implements ResultState {
  const factory ResultLoading() = _$ResultLoadingImpl;
}

/// @nodoc
abstract class _$$ResultAudioReadyImplCopyWith<$Res> {
  factory _$$ResultAudioReadyImplCopyWith(_$ResultAudioReadyImpl value,
          $Res Function(_$ResultAudioReadyImpl) then) =
      __$$ResultAudioReadyImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ResultAudioReadyImplCopyWithImpl<$Res>
    extends _$ResultStateCopyWithImpl<$Res, _$ResultAudioReadyImpl>
    implements _$$ResultAudioReadyImplCopyWith<$Res> {
  __$$ResultAudioReadyImplCopyWithImpl(_$ResultAudioReadyImpl _value,
      $Res Function(_$ResultAudioReadyImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ResultAudioReadyImpl implements ResultAudioReady {
  const _$ResultAudioReadyImpl();

  @override
  String toString() {
    return 'ResultState.audioReady()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ResultAudioReadyImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() audioReady,
    required TResult Function(String message) error,
    required TResult Function(String checkoutUrl) printReady,
    required TResult Function() pdfDownloaded,
  }) {
    return audioReady();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? audioReady,
    TResult? Function(String message)? error,
    TResult? Function(String checkoutUrl)? printReady,
    TResult? Function()? pdfDownloaded,
  }) {
    return audioReady?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? audioReady,
    TResult Function(String message)? error,
    TResult Function(String checkoutUrl)? printReady,
    TResult Function()? pdfDownloaded,
    required TResult orElse(),
  }) {
    if (audioReady != null) {
      return audioReady();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ResultInitial value) initial,
    required TResult Function(ResultLoading value) loading,
    required TResult Function(ResultAudioReady value) audioReady,
    required TResult Function(ResultError value) error,
    required TResult Function(ResultPrintReady value) printReady,
    required TResult Function(ResultPdfDownloaded value) pdfDownloaded,
  }) {
    return audioReady(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ResultInitial value)? initial,
    TResult? Function(ResultLoading value)? loading,
    TResult? Function(ResultAudioReady value)? audioReady,
    TResult? Function(ResultError value)? error,
    TResult? Function(ResultPrintReady value)? printReady,
    TResult? Function(ResultPdfDownloaded value)? pdfDownloaded,
  }) {
    return audioReady?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ResultInitial value)? initial,
    TResult Function(ResultLoading value)? loading,
    TResult Function(ResultAudioReady value)? audioReady,
    TResult Function(ResultError value)? error,
    TResult Function(ResultPrintReady value)? printReady,
    TResult Function(ResultPdfDownloaded value)? pdfDownloaded,
    required TResult orElse(),
  }) {
    if (audioReady != null) {
      return audioReady(this);
    }
    return orElse();
  }
}

abstract class ResultAudioReady implements ResultState {
  const factory ResultAudioReady() = _$ResultAudioReadyImpl;
}

/// @nodoc
abstract class _$$ResultErrorImplCopyWith<$Res> {
  factory _$$ResultErrorImplCopyWith(
          _$ResultErrorImpl value, $Res Function(_$ResultErrorImpl) then) =
      __$$ResultErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ResultErrorImplCopyWithImpl<$Res>
    extends _$ResultStateCopyWithImpl<$Res, _$ResultErrorImpl>
    implements _$$ResultErrorImplCopyWith<$Res> {
  __$$ResultErrorImplCopyWithImpl(
      _$ResultErrorImpl _value, $Res Function(_$ResultErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$ResultErrorImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ResultErrorImpl implements ResultError {
  const _$ResultErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'ResultState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ResultErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ResultErrorImplCopyWith<_$ResultErrorImpl> get copyWith =>
      __$$ResultErrorImplCopyWithImpl<_$ResultErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() audioReady,
    required TResult Function(String message) error,
    required TResult Function(String checkoutUrl) printReady,
    required TResult Function() pdfDownloaded,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? audioReady,
    TResult? Function(String message)? error,
    TResult? Function(String checkoutUrl)? printReady,
    TResult? Function()? pdfDownloaded,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? audioReady,
    TResult Function(String message)? error,
    TResult Function(String checkoutUrl)? printReady,
    TResult Function()? pdfDownloaded,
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
    required TResult Function(ResultInitial value) initial,
    required TResult Function(ResultLoading value) loading,
    required TResult Function(ResultAudioReady value) audioReady,
    required TResult Function(ResultError value) error,
    required TResult Function(ResultPrintReady value) printReady,
    required TResult Function(ResultPdfDownloaded value) pdfDownloaded,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ResultInitial value)? initial,
    TResult? Function(ResultLoading value)? loading,
    TResult? Function(ResultAudioReady value)? audioReady,
    TResult? Function(ResultError value)? error,
    TResult? Function(ResultPrintReady value)? printReady,
    TResult? Function(ResultPdfDownloaded value)? pdfDownloaded,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ResultInitial value)? initial,
    TResult Function(ResultLoading value)? loading,
    TResult Function(ResultAudioReady value)? audioReady,
    TResult Function(ResultError value)? error,
    TResult Function(ResultPrintReady value)? printReady,
    TResult Function(ResultPdfDownloaded value)? pdfDownloaded,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class ResultError implements ResultState {
  const factory ResultError(final String message) = _$ResultErrorImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$ResultErrorImplCopyWith<_$ResultErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ResultPrintReadyImplCopyWith<$Res> {
  factory _$$ResultPrintReadyImplCopyWith(_$ResultPrintReadyImpl value,
          $Res Function(_$ResultPrintReadyImpl) then) =
      __$$ResultPrintReadyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String checkoutUrl});
}

/// @nodoc
class __$$ResultPrintReadyImplCopyWithImpl<$Res>
    extends _$ResultStateCopyWithImpl<$Res, _$ResultPrintReadyImpl>
    implements _$$ResultPrintReadyImplCopyWith<$Res> {
  __$$ResultPrintReadyImplCopyWithImpl(_$ResultPrintReadyImpl _value,
      $Res Function(_$ResultPrintReadyImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? checkoutUrl = null,
  }) {
    return _then(_$ResultPrintReadyImpl(
      null == checkoutUrl
          ? _value.checkoutUrl
          : checkoutUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ResultPrintReadyImpl implements ResultPrintReady {
  const _$ResultPrintReadyImpl(this.checkoutUrl);

  @override
  final String checkoutUrl;

  @override
  String toString() {
    return 'ResultState.printReady(checkoutUrl: $checkoutUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ResultPrintReadyImpl &&
            (identical(other.checkoutUrl, checkoutUrl) ||
                other.checkoutUrl == checkoutUrl));
  }

  @override
  int get hashCode => Object.hash(runtimeType, checkoutUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ResultPrintReadyImplCopyWith<_$ResultPrintReadyImpl> get copyWith =>
      __$$ResultPrintReadyImplCopyWithImpl<_$ResultPrintReadyImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() audioReady,
    required TResult Function(String message) error,
    required TResult Function(String checkoutUrl) printReady,
    required TResult Function() pdfDownloaded,
  }) {
    return printReady(checkoutUrl);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? audioReady,
    TResult? Function(String message)? error,
    TResult? Function(String checkoutUrl)? printReady,
    TResult? Function()? pdfDownloaded,
  }) {
    return printReady?.call(checkoutUrl);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? audioReady,
    TResult Function(String message)? error,
    TResult Function(String checkoutUrl)? printReady,
    TResult Function()? pdfDownloaded,
    required TResult orElse(),
  }) {
    if (printReady != null) {
      return printReady(checkoutUrl);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ResultInitial value) initial,
    required TResult Function(ResultLoading value) loading,
    required TResult Function(ResultAudioReady value) audioReady,
    required TResult Function(ResultError value) error,
    required TResult Function(ResultPrintReady value) printReady,
    required TResult Function(ResultPdfDownloaded value) pdfDownloaded,
  }) {
    return printReady(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ResultInitial value)? initial,
    TResult? Function(ResultLoading value)? loading,
    TResult? Function(ResultAudioReady value)? audioReady,
    TResult? Function(ResultError value)? error,
    TResult? Function(ResultPrintReady value)? printReady,
    TResult? Function(ResultPdfDownloaded value)? pdfDownloaded,
  }) {
    return printReady?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ResultInitial value)? initial,
    TResult Function(ResultLoading value)? loading,
    TResult Function(ResultAudioReady value)? audioReady,
    TResult Function(ResultError value)? error,
    TResult Function(ResultPrintReady value)? printReady,
    TResult Function(ResultPdfDownloaded value)? pdfDownloaded,
    required TResult orElse(),
  }) {
    if (printReady != null) {
      return printReady(this);
    }
    return orElse();
  }
}

abstract class ResultPrintReady implements ResultState {
  const factory ResultPrintReady(final String checkoutUrl) =
      _$ResultPrintReadyImpl;

  String get checkoutUrl;
  @JsonKey(ignore: true)
  _$$ResultPrintReadyImplCopyWith<_$ResultPrintReadyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ResultPdfDownloadedImplCopyWith<$Res> {
  factory _$$ResultPdfDownloadedImplCopyWith(_$ResultPdfDownloadedImpl value,
          $Res Function(_$ResultPdfDownloadedImpl) then) =
      __$$ResultPdfDownloadedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ResultPdfDownloadedImplCopyWithImpl<$Res>
    extends _$ResultStateCopyWithImpl<$Res, _$ResultPdfDownloadedImpl>
    implements _$$ResultPdfDownloadedImplCopyWith<$Res> {
  __$$ResultPdfDownloadedImplCopyWithImpl(_$ResultPdfDownloadedImpl _value,
      $Res Function(_$ResultPdfDownloadedImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ResultPdfDownloadedImpl implements ResultPdfDownloaded {
  const _$ResultPdfDownloadedImpl();

  @override
  String toString() {
    return 'ResultState.pdfDownloaded()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ResultPdfDownloadedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() audioReady,
    required TResult Function(String message) error,
    required TResult Function(String checkoutUrl) printReady,
    required TResult Function() pdfDownloaded,
  }) {
    return pdfDownloaded();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? audioReady,
    TResult? Function(String message)? error,
    TResult? Function(String checkoutUrl)? printReady,
    TResult? Function()? pdfDownloaded,
  }) {
    return pdfDownloaded?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? audioReady,
    TResult Function(String message)? error,
    TResult Function(String checkoutUrl)? printReady,
    TResult Function()? pdfDownloaded,
    required TResult orElse(),
  }) {
    if (pdfDownloaded != null) {
      return pdfDownloaded();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ResultInitial value) initial,
    required TResult Function(ResultLoading value) loading,
    required TResult Function(ResultAudioReady value) audioReady,
    required TResult Function(ResultError value) error,
    required TResult Function(ResultPrintReady value) printReady,
    required TResult Function(ResultPdfDownloaded value) pdfDownloaded,
  }) {
    return pdfDownloaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ResultInitial value)? initial,
    TResult? Function(ResultLoading value)? loading,
    TResult? Function(ResultAudioReady value)? audioReady,
    TResult? Function(ResultError value)? error,
    TResult? Function(ResultPrintReady value)? printReady,
    TResult? Function(ResultPdfDownloaded value)? pdfDownloaded,
  }) {
    return pdfDownloaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ResultInitial value)? initial,
    TResult Function(ResultLoading value)? loading,
    TResult Function(ResultAudioReady value)? audioReady,
    TResult Function(ResultError value)? error,
    TResult Function(ResultPrintReady value)? printReady,
    TResult Function(ResultPdfDownloaded value)? pdfDownloaded,
    required TResult orElse(),
  }) {
    if (pdfDownloaded != null) {
      return pdfDownloaded(this);
    }
    return orElse();
  }
}

abstract class ResultPdfDownloaded implements ResultState {
  const factory ResultPdfDownloaded() = _$ResultPdfDownloadedImpl;
}
