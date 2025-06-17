// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pricing_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PricingState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() success,
    required TResult Function(String message) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? success,
    TResult? Function(String message)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? success,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PricingStateInitial value) initial,
    required TResult Function(PricingStateLoading value) loading,
    required TResult Function(PricingStateSuccess value) success,
    required TResult Function(PricingStateError value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PricingStateInitial value)? initial,
    TResult? Function(PricingStateLoading value)? loading,
    TResult? Function(PricingStateSuccess value)? success,
    TResult? Function(PricingStateError value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PricingStateInitial value)? initial,
    TResult Function(PricingStateLoading value)? loading,
    TResult Function(PricingStateSuccess value)? success,
    TResult Function(PricingStateError value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PricingStateCopyWith<$Res> {
  factory $PricingStateCopyWith(
          PricingState value, $Res Function(PricingState) then) =
      _$PricingStateCopyWithImpl<$Res, PricingState>;
}

/// @nodoc
class _$PricingStateCopyWithImpl<$Res, $Val extends PricingState>
    implements $PricingStateCopyWith<$Res> {
  _$PricingStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$PricingStateInitialImplCopyWith<$Res> {
  factory _$$PricingStateInitialImplCopyWith(_$PricingStateInitialImpl value,
          $Res Function(_$PricingStateInitialImpl) then) =
      __$$PricingStateInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PricingStateInitialImplCopyWithImpl<$Res>
    extends _$PricingStateCopyWithImpl<$Res, _$PricingStateInitialImpl>
    implements _$$PricingStateInitialImplCopyWith<$Res> {
  __$$PricingStateInitialImplCopyWithImpl(_$PricingStateInitialImpl _value,
      $Res Function(_$PricingStateInitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$PricingStateInitialImpl implements PricingStateInitial {
  const _$PricingStateInitialImpl();

  @override
  String toString() {
    return 'PricingState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PricingStateInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() success,
    required TResult Function(String message) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? success,
    TResult? Function(String message)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? success,
    TResult Function(String message)? error,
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
    required TResult Function(PricingStateInitial value) initial,
    required TResult Function(PricingStateLoading value) loading,
    required TResult Function(PricingStateSuccess value) success,
    required TResult Function(PricingStateError value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PricingStateInitial value)? initial,
    TResult? Function(PricingStateLoading value)? loading,
    TResult? Function(PricingStateSuccess value)? success,
    TResult? Function(PricingStateError value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PricingStateInitial value)? initial,
    TResult Function(PricingStateLoading value)? loading,
    TResult Function(PricingStateSuccess value)? success,
    TResult Function(PricingStateError value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class PricingStateInitial implements PricingState {
  const factory PricingStateInitial() = _$PricingStateInitialImpl;
}

/// @nodoc
abstract class _$$PricingStateLoadingImplCopyWith<$Res> {
  factory _$$PricingStateLoadingImplCopyWith(_$PricingStateLoadingImpl value,
          $Res Function(_$PricingStateLoadingImpl) then) =
      __$$PricingStateLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PricingStateLoadingImplCopyWithImpl<$Res>
    extends _$PricingStateCopyWithImpl<$Res, _$PricingStateLoadingImpl>
    implements _$$PricingStateLoadingImplCopyWith<$Res> {
  __$$PricingStateLoadingImplCopyWithImpl(_$PricingStateLoadingImpl _value,
      $Res Function(_$PricingStateLoadingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$PricingStateLoadingImpl implements PricingStateLoading {
  const _$PricingStateLoadingImpl();

  @override
  String toString() {
    return 'PricingState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PricingStateLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() success,
    required TResult Function(String message) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? success,
    TResult? Function(String message)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? success,
    TResult Function(String message)? error,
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
    required TResult Function(PricingStateInitial value) initial,
    required TResult Function(PricingStateLoading value) loading,
    required TResult Function(PricingStateSuccess value) success,
    required TResult Function(PricingStateError value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PricingStateInitial value)? initial,
    TResult? Function(PricingStateLoading value)? loading,
    TResult? Function(PricingStateSuccess value)? success,
    TResult? Function(PricingStateError value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PricingStateInitial value)? initial,
    TResult Function(PricingStateLoading value)? loading,
    TResult Function(PricingStateSuccess value)? success,
    TResult Function(PricingStateError value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class PricingStateLoading implements PricingState {
  const factory PricingStateLoading() = _$PricingStateLoadingImpl;
}

/// @nodoc
abstract class _$$PricingStateSuccessImplCopyWith<$Res> {
  factory _$$PricingStateSuccessImplCopyWith(_$PricingStateSuccessImpl value,
          $Res Function(_$PricingStateSuccessImpl) then) =
      __$$PricingStateSuccessImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PricingStateSuccessImplCopyWithImpl<$Res>
    extends _$PricingStateCopyWithImpl<$Res, _$PricingStateSuccessImpl>
    implements _$$PricingStateSuccessImplCopyWith<$Res> {
  __$$PricingStateSuccessImplCopyWithImpl(_$PricingStateSuccessImpl _value,
      $Res Function(_$PricingStateSuccessImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$PricingStateSuccessImpl implements PricingStateSuccess {
  const _$PricingStateSuccessImpl();

  @override
  String toString() {
    return 'PricingState.success()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PricingStateSuccessImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() success,
    required TResult Function(String message) error,
  }) {
    return success();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? success,
    TResult? Function(String message)? error,
  }) {
    return success?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? success,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PricingStateInitial value) initial,
    required TResult Function(PricingStateLoading value) loading,
    required TResult Function(PricingStateSuccess value) success,
    required TResult Function(PricingStateError value) error,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PricingStateInitial value)? initial,
    TResult? Function(PricingStateLoading value)? loading,
    TResult? Function(PricingStateSuccess value)? success,
    TResult? Function(PricingStateError value)? error,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PricingStateInitial value)? initial,
    TResult Function(PricingStateLoading value)? loading,
    TResult Function(PricingStateSuccess value)? success,
    TResult Function(PricingStateError value)? error,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class PricingStateSuccess implements PricingState {
  const factory PricingStateSuccess() = _$PricingStateSuccessImpl;
}

/// @nodoc
abstract class _$$PricingStateErrorImplCopyWith<$Res> {
  factory _$$PricingStateErrorImplCopyWith(_$PricingStateErrorImpl value,
          $Res Function(_$PricingStateErrorImpl) then) =
      __$$PricingStateErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$PricingStateErrorImplCopyWithImpl<$Res>
    extends _$PricingStateCopyWithImpl<$Res, _$PricingStateErrorImpl>
    implements _$$PricingStateErrorImplCopyWith<$Res> {
  __$$PricingStateErrorImplCopyWithImpl(_$PricingStateErrorImpl _value,
      $Res Function(_$PricingStateErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$PricingStateErrorImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$PricingStateErrorImpl implements PricingStateError {
  const _$PricingStateErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'PricingState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PricingStateErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PricingStateErrorImplCopyWith<_$PricingStateErrorImpl> get copyWith =>
      __$$PricingStateErrorImplCopyWithImpl<_$PricingStateErrorImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() success,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? success,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? success,
    TResult Function(String message)? error,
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
    required TResult Function(PricingStateInitial value) initial,
    required TResult Function(PricingStateLoading value) loading,
    required TResult Function(PricingStateSuccess value) success,
    required TResult Function(PricingStateError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PricingStateInitial value)? initial,
    TResult? Function(PricingStateLoading value)? loading,
    TResult? Function(PricingStateSuccess value)? success,
    TResult? Function(PricingStateError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PricingStateInitial value)? initial,
    TResult Function(PricingStateLoading value)? loading,
    TResult Function(PricingStateSuccess value)? success,
    TResult Function(PricingStateError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class PricingStateError implements PricingState {
  const factory PricingStateError(final String message) =
      _$PricingStateErrorImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$PricingStateErrorImplCopyWith<_$PricingStateErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
