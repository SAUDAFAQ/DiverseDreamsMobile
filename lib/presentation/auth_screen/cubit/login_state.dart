import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_state.freezed.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial() = LoginInitial;
  const factory LoginState.loading() = LoginLoading;
  const factory LoginState.success(String navigationPath, bool isNewUser) =
      LoginSuccess;
  const factory LoginState.message(String messsage) = LoginMessage;

  const factory LoginState.error(String message) = LoginError;
}
