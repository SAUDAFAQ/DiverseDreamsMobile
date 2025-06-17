import 'package:bloc/bloc.dart';
import 'package:url_launcher/url_launcher_string.dart';
import '../../utils/config.dart';
import 'pricing_state.dart';

class PricingCubit extends Cubit<PricingState> {
  PricingCubit() : super(const PricingState.initial());

  Future<void> startSubscription() async {
    emit(const PricingState.loading());

    try {
      // Start the subscription
      const url = stripeSubscriptionUrl;
      if (await canLaunchUrlString(url)) {
        await launchUrlString(url);
        emit(const PricingState.success());
      } else {
        emit(const PricingState.error('Could not launch the URL.'));
      }
    } catch (e) {
      emit(PricingState.error('An error occurred: $e'));
    }
  }

  Future<void> manageSubscription() async {
    emit(const PricingState.loading());

    try {
      // Manage the subscription
      const url = 'https://billing.stripe.com/p/login/3csdU5gIL3ghen6288';
      if (await canLaunchUrlString(url)) {
        await launchUrlString(url);
        emit(const PricingState.success());
      } else {
        emit(const PricingState.error('Could not launch the URL.'));
      }
    } catch (e) {
      emit(PricingState.error('An error occurred: $e'));
    }
  }
}
