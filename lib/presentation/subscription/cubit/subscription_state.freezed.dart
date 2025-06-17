// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SubscriptionState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(String message) loaded,
    required TResult Function() success,
    required TResult Function(String errorMessage) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(String message)? loaded,
    TResult? Function()? success,
    TResult? Function(String errorMessage)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(String message)? loaded,
    TResult Function()? success,
    TResult Function(String errorMessage)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SubscriptionStateLoading value) loading,
    required TResult Function(SubscriptionStateLoaded value) loaded,
    required TResult Function(SubscriptionStateSuccess value) success,
    required TResult Function(SubscriptionStateError value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SubscriptionStateLoading value)? loading,
    TResult? Function(SubscriptionStateLoaded value)? loaded,
    TResult? Function(SubscriptionStateSuccess value)? success,
    TResult? Function(SubscriptionStateError value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SubscriptionStateLoading value)? loading,
    TResult Function(SubscriptionStateLoaded value)? loaded,
    TResult Function(SubscriptionStateSuccess value)? success,
    TResult Function(SubscriptionStateError value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionStateCopyWith<$Res> {
  factory $SubscriptionStateCopyWith(
          SubscriptionState value, $Res Function(SubscriptionState) then) =
      _$SubscriptionStateCopyWithImpl<$Res, SubscriptionState>;
}

/// @nodoc
class _$SubscriptionStateCopyWithImpl<$Res, $Val extends SubscriptionState>
    implements $SubscriptionStateCopyWith<$Res> {
  _$SubscriptionStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$SubscriptionStateLoadingImplCopyWith<$Res> {
  factory _$$SubscriptionStateLoadingImplCopyWith(
          _$SubscriptionStateLoadingImpl value,
          $Res Function(_$SubscriptionStateLoadingImpl) then) =
      __$$SubscriptionStateLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SubscriptionStateLoadingImplCopyWithImpl<$Res>
    extends _$SubscriptionStateCopyWithImpl<$Res,
        _$SubscriptionStateLoadingImpl>
    implements _$$SubscriptionStateLoadingImplCopyWith<$Res> {
  __$$SubscriptionStateLoadingImplCopyWithImpl(
      _$SubscriptionStateLoadingImpl _value,
      $Res Function(_$SubscriptionStateLoadingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$SubscriptionStateLoadingImpl implements SubscriptionStateLoading {
  const _$SubscriptionStateLoadingImpl();

  @override
  String toString() {
    return 'SubscriptionState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionStateLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(String message) loaded,
    required TResult Function() success,
    required TResult Function(String errorMessage) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(String message)? loaded,
    TResult? Function()? success,
    TResult? Function(String errorMessage)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(String message)? loaded,
    TResult Function()? success,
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
    required TResult Function(SubscriptionStateLoading value) loading,
    required TResult Function(SubscriptionStateLoaded value) loaded,
    required TResult Function(SubscriptionStateSuccess value) success,
    required TResult Function(SubscriptionStateError value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SubscriptionStateLoading value)? loading,
    TResult? Function(SubscriptionStateLoaded value)? loaded,
    TResult? Function(SubscriptionStateSuccess value)? success,
    TResult? Function(SubscriptionStateError value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SubscriptionStateLoading value)? loading,
    TResult Function(SubscriptionStateLoaded value)? loaded,
    TResult Function(SubscriptionStateSuccess value)? success,
    TResult Function(SubscriptionStateError value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class SubscriptionStateLoading implements SubscriptionState {
  const factory SubscriptionStateLoading() = _$SubscriptionStateLoadingImpl;
}

/// @nodoc
abstract class _$$SubscriptionStateLoadedImplCopyWith<$Res> {
  factory _$$SubscriptionStateLoadedImplCopyWith(
          _$SubscriptionStateLoadedImpl value,
          $Res Function(_$SubscriptionStateLoadedImpl) then) =
      __$$SubscriptionStateLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$SubscriptionStateLoadedImplCopyWithImpl<$Res>
    extends _$SubscriptionStateCopyWithImpl<$Res, _$SubscriptionStateLoadedImpl>
    implements _$$SubscriptionStateLoadedImplCopyWith<$Res> {
  __$$SubscriptionStateLoadedImplCopyWithImpl(
      _$SubscriptionStateLoadedImpl _value,
      $Res Function(_$SubscriptionStateLoadedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$SubscriptionStateLoadedImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$SubscriptionStateLoadedImpl implements SubscriptionStateLoaded {
  const _$SubscriptionStateLoadedImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'SubscriptionState.loaded(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionStateLoadedImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionStateLoadedImplCopyWith<_$SubscriptionStateLoadedImpl>
      get copyWith => __$$SubscriptionStateLoadedImplCopyWithImpl<
          _$SubscriptionStateLoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(String message) loaded,
    required TResult Function() success,
    required TResult Function(String errorMessage) error,
  }) {
    return loaded(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(String message)? loaded,
    TResult? Function()? success,
    TResult? Function(String errorMessage)? error,
  }) {
    return loaded?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(String message)? loaded,
    TResult Function()? success,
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
    required TResult Function(SubscriptionStateLoading value) loading,
    required TResult Function(SubscriptionStateLoaded value) loaded,
    required TResult Function(SubscriptionStateSuccess value) success,
    required TResult Function(SubscriptionStateError value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SubscriptionStateLoading value)? loading,
    TResult? Function(SubscriptionStateLoaded value)? loaded,
    TResult? Function(SubscriptionStateSuccess value)? success,
    TResult? Function(SubscriptionStateError value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SubscriptionStateLoading value)? loading,
    TResult Function(SubscriptionStateLoaded value)? loaded,
    TResult Function(SubscriptionStateSuccess value)? success,
    TResult Function(SubscriptionStateError value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class SubscriptionStateLoaded implements SubscriptionState {
  const factory SubscriptionStateLoaded(final String message) =
      _$SubscriptionStateLoadedImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$SubscriptionStateLoadedImplCopyWith<_$SubscriptionStateLoadedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SubscriptionStateSuccessImplCopyWith<$Res> {
  factory _$$SubscriptionStateSuccessImplCopyWith(
          _$SubscriptionStateSuccessImpl value,
          $Res Function(_$SubscriptionStateSuccessImpl) then) =
      __$$SubscriptionStateSuccessImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SubscriptionStateSuccessImplCopyWithImpl<$Res>
    extends _$SubscriptionStateCopyWithImpl<$Res,
        _$SubscriptionStateSuccessImpl>
    implements _$$SubscriptionStateSuccessImplCopyWith<$Res> {
  __$$SubscriptionStateSuccessImplCopyWithImpl(
      _$SubscriptionStateSuccessImpl _value,
      $Res Function(_$SubscriptionStateSuccessImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$SubscriptionStateSuccessImpl implements SubscriptionStateSuccess {
  const _$SubscriptionStateSuccessImpl();

  @override
  String toString() {
    return 'SubscriptionState.success()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionStateSuccessImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(String message) loaded,
    required TResult Function() success,
    required TResult Function(String errorMessage) error,
  }) {
    return success();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(String message)? loaded,
    TResult? Function()? success,
    TResult? Function(String errorMessage)? error,
  }) {
    return success?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(String message)? loaded,
    TResult Function()? success,
    TResult Function(String errorMessage)? error,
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
    required TResult Function(SubscriptionStateLoading value) loading,
    required TResult Function(SubscriptionStateLoaded value) loaded,
    required TResult Function(SubscriptionStateSuccess value) success,
    required TResult Function(SubscriptionStateError value) error,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SubscriptionStateLoading value)? loading,
    TResult? Function(SubscriptionStateLoaded value)? loaded,
    TResult? Function(SubscriptionStateSuccess value)? success,
    TResult? Function(SubscriptionStateError value)? error,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SubscriptionStateLoading value)? loading,
    TResult Function(SubscriptionStateLoaded value)? loaded,
    TResult Function(SubscriptionStateSuccess value)? success,
    TResult Function(SubscriptionStateError value)? error,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class SubscriptionStateSuccess implements SubscriptionState {
  const factory SubscriptionStateSuccess() = _$SubscriptionStateSuccessImpl;
}

/// @nodoc
abstract class _$$SubscriptionStateErrorImplCopyWith<$Res> {
  factory _$$SubscriptionStateErrorImplCopyWith(
          _$SubscriptionStateErrorImpl value,
          $Res Function(_$SubscriptionStateErrorImpl) then) =
      __$$SubscriptionStateErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String errorMessage});
}

/// @nodoc
class __$$SubscriptionStateErrorImplCopyWithImpl<$Res>
    extends _$SubscriptionStateCopyWithImpl<$Res, _$SubscriptionStateErrorImpl>
    implements _$$SubscriptionStateErrorImplCopyWith<$Res> {
  __$$SubscriptionStateErrorImplCopyWithImpl(
      _$SubscriptionStateErrorImpl _value,
      $Res Function(_$SubscriptionStateErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? errorMessage = null,
  }) {
    return _then(_$SubscriptionStateErrorImpl(
      null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$SubscriptionStateErrorImpl implements SubscriptionStateError {
  const _$SubscriptionStateErrorImpl(this.errorMessage);

  @override
  final String errorMessage;

  @override
  String toString() {
    return 'SubscriptionState.error(errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionStateErrorImpl &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, errorMessage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionStateErrorImplCopyWith<_$SubscriptionStateErrorImpl>
      get copyWith => __$$SubscriptionStateErrorImplCopyWithImpl<
          _$SubscriptionStateErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function(String message) loaded,
    required TResult Function() success,
    required TResult Function(String errorMessage) error,
  }) {
    return error(errorMessage);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function(String message)? loaded,
    TResult? Function()? success,
    TResult? Function(String errorMessage)? error,
  }) {
    return error?.call(errorMessage);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function(String message)? loaded,
    TResult Function()? success,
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
    required TResult Function(SubscriptionStateLoading value) loading,
    required TResult Function(SubscriptionStateLoaded value) loaded,
    required TResult Function(SubscriptionStateSuccess value) success,
    required TResult Function(SubscriptionStateError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SubscriptionStateLoading value)? loading,
    TResult? Function(SubscriptionStateLoaded value)? loaded,
    TResult? Function(SubscriptionStateSuccess value)? success,
    TResult? Function(SubscriptionStateError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SubscriptionStateLoading value)? loading,
    TResult Function(SubscriptionStateLoaded value)? loaded,
    TResult Function(SubscriptionStateSuccess value)? success,
    TResult Function(SubscriptionStateError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class SubscriptionStateError implements SubscriptionState {
  const factory SubscriptionStateError(final String errorMessage) =
      _$SubscriptionStateErrorImpl;

  String get errorMessage;
  @JsonKey(ignore: true)
  _$$SubscriptionStateErrorImplCopyWith<_$SubscriptionStateErrorImpl>
      get copyWith => throw _privateConstructorUsedError;
}
