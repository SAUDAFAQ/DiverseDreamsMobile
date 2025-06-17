import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_state.freezed.dart';

@freezed
class SubscriptionState with _$SubscriptionState {
  const factory SubscriptionState.loading() = SubscriptionStateLoading;
  const factory SubscriptionState.loaded(String message) =
      SubscriptionStateLoaded;
  const factory SubscriptionState.success() = SubscriptionStateSuccess;
  const factory SubscriptionState.error(String errorMessage) =
      SubscriptionStateError;
}
