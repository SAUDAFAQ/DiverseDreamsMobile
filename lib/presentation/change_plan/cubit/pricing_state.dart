import 'package:freezed_annotation/freezed_annotation.dart';

part 'pricing_state.freezed.dart';

@freezed
class PricingState with _$PricingState {
  const factory PricingState.initial() = PricingStateInitial;
  const factory PricingState.loading() = PricingStateLoading;
  const factory PricingState.success() = PricingStateSuccess;
  const factory PricingState.error(String message) = PricingStateError;
}
