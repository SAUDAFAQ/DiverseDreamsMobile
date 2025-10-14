abstract class SubscriptionState {
  const SubscriptionState();
}

class SubscriptionInitial extends SubscriptionState {
  const SubscriptionInitial();
}

class SubscriptionLoading extends SubscriptionState {
  const SubscriptionLoading();
}

class SubscriptionLoaded extends SubscriptionState {
  final bool hasActiveSubscription;
  final String? currentPlanId;
  final String? subscriptionId;
  final DateTime? expiryDate;
  final List<Map<String, dynamic>>? subscriptions;

  const SubscriptionLoaded({
    required this.hasActiveSubscription,
    this.currentPlanId,
    this.subscriptionId,
    this.expiryDate,
    this.subscriptions,
  });

  T maybeWhen<T>({
    required T Function() orElse,
    T Function(
      bool hasActiveSubscription,
      String? currentPlanId,
      String? subscriptionId,
      DateTime? expiryDate,
      List<Map<String, dynamic>>? subscriptions,
    )? loaded,
  }) {
    if (loaded != null) {
      return loaded(
        hasActiveSubscription,
        currentPlanId,
        subscriptionId,
        expiryDate,
        subscriptions,
      );
    }
    return orElse();
  }
}

class SubscriptionProcessing extends SubscriptionState {
  final String message;

  const SubscriptionProcessing({required this.message});

  T maybeWhen<T>({
    required T Function() orElse,
    T Function(String message)? processing,
  }) {
    if (processing != null) {
      return processing(message);
    }
    return orElse();
  }
}

class SubscriptionSuccess extends SubscriptionState {
  final String message;
  final String? subscriptionId;

  const SubscriptionSuccess({
    required this.message,
    this.subscriptionId,
  });

  T maybeWhen<T>({
    required T Function() orElse,
    T Function(String message, String? subscriptionId)? success,
  }) {
    if (success != null) {
      return success(message, subscriptionId);
    }
    return orElse();
  }
}

class SubscriptionError extends SubscriptionState {
  final String message;

  const SubscriptionError({required this.message});

  T maybeWhen<T>({
    required T Function() orElse,
    T Function(String message)? error,
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }
}

// Extension to add maybeWhen to all states
extension SubscriptionStateExtension on SubscriptionState {
  T maybeWhen<T>({
    required T Function() orElse,
    T Function()? initial,
    T Function()? loading,
    T Function(
      bool hasActiveSubscription,
      String? currentPlanId,
      String? subscriptionId,
      DateTime? expiryDate,
      List<Map<String, dynamic>>? subscriptions,
    )? loaded,
    T Function(String message)? processing,
    T Function(String message, String? subscriptionId)? success,
    T Function(String message)? error,
  }) {
    if (this is SubscriptionInitial && initial != null) {
      return initial();
    } else if (this is SubscriptionLoading && loading != null) {
      return loading();
    } else if (this is SubscriptionLoaded && loaded != null) {
      final state = this as SubscriptionLoaded;
      return loaded(
        state.hasActiveSubscription,
        state.currentPlanId,
        state.subscriptionId,
        state.expiryDate,
        state.subscriptions,
      );
    } else if (this is SubscriptionProcessing && processing != null) {
      return processing((this as SubscriptionProcessing).message);
    } else if (this is SubscriptionSuccess && success != null) {
      final state = this as SubscriptionSuccess;
      return success(state.message, state.subscriptionId);
    } else if (this is SubscriptionError && error != null) {
      return error((this as SubscriptionError).message);
    }
    return orElse();
  }
}
