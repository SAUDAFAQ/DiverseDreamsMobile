import 'package:diverse_dream/widget/fluid_press_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/stripe/stripe_config.dart';
import '../../constant/app_images.dart';
import '../utils/color_utils.dart';
import 'cubit/subscription_cubit_new.dart';
import 'cubit/subscription_state.dart';

class SubscriptionScreenNew extends StatefulWidget {
  const SubscriptionScreenNew({super.key});

  @override
  State<SubscriptionScreenNew> createState() => _SubscriptionScreenNewState();
}

class _SubscriptionScreenNewState extends State<SubscriptionScreenNew> {
  String? _selectedPlanId;

  @override
  void initState() {
    super.initState();
    // Set free plan as initially selected
    _selectedPlanId = 'free';
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return BlocProvider(
      create: (_) => SubscriptionCubitNew(),
      child: Scaffold(
        body: Stack(
          children: [
            // Background image
            Positioned.fill(
              child: Image.asset(
                AppImages.homePageBackground,
                fit: BoxFit.cover,
              ),
            ),

            // Main content
            SafeArea(
              child: BlocConsumer<SubscriptionCubitNew, SubscriptionState>(
                listener: (context, state) {
                  state.maybeWhen(
                    success: (message, subscriptionId) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(message),
                          backgroundColor: Colors.green,
                          duration: const Duration(seconds: 3),
                        ),
                      );
                    },
                    error: (message) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(message),
                          backgroundColor: Colors.red,
                          duration: const Duration(seconds: 4),
                        ),
                      );
                    },
                    orElse: () {},
                  );
                },
                builder: (context, state) {
                  return Container(
                    margin: EdgeInsets.symmetric(
                      horizontal: isMobile ? 10.0 : 40.0,
                      vertical: isMobile ? 10.0 : 40.0,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        // Header
                        _buildHeader(context, isMobile),

                        // Content
                        Expanded(
                          child: state.maybeWhen(
                            loading:
                                () => Container(
                                  height: double.infinity,
                                  decoration: const BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'assets/icons/mobile/bg_storygenerator_mobile.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                ),
                            processing:
                                (message) => _buildSubscriptionContent(
                                  context,
                                  isMobile,
                                  false,
                                  null,
                                  null,
                                  null,
                                  state,
                                ),
                            loaded: (
                              hasActive,
                              currentPlanId,
                              subscriptionId,
                              expiryDate,
                              subscriptions,
                            ) {
                              return _buildSubscriptionContent(
                                context,
                                isMobile,
                                hasActive,
                                hasActive
                                    ? currentPlanId
                                    : 'free', // Only default to free if no active subscription
                                subscriptionId,
                                expiryDate,
                                state,
                              );
                            },
                            orElse:
                                () => _buildSubscriptionContent(
                                  context,
                                  isMobile,
                                  false,
                                  'free', // Default to free plan
                                  null,
                                  null,
                                  state,
                                ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isMobile) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: hexToColor('#424376'),
              size: 28,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Choose Your Plan',
              style: TextStyle(
                fontFamily: 'PlaypenSans',
                fontWeight: FontWeight.w700,
                fontSize: isMobile ? 20 : 28,
                color: hexToColor('#424376'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubscriptionContent(
    BuildContext context,
    bool isMobile,
    bool hasActiveSubscription,
    String? currentPlanId,
    String? subscriptionId,
    DateTime? expiryDate,
    SubscriptionState state,
  ) {
    final cubit = context.read<SubscriptionCubitNew>();
    final plans = cubit.getAvailablePlans();
    final selectedPlan =
        _selectedPlanId != null
            ? plans.firstWhere(
              (p) => p.id == _selectedPlanId,
              orElse: () => plans.first,
            )
            : null;

    return SingleChildScrollView(
      padding: EdgeInsets.all(isMobile ? 16.0 : 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Current subscription status
          if (hasActiveSubscription) ...[
            _buildCurrentSubscriptionCard(
              context,
              isMobile,
              currentPlanId,
              subscriptionId,
              expiryDate,
            ),
            const SizedBox(height: 24),
          ],

          // Subscription plans
          ...plans.map(
            (plan) => Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: _buildPlanCard(
                context,
                plan,
                isMobile,
                isCurrentPlan: plan.id == currentPlanId,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Subscribe button
          if (_selectedPlanId != null && _selectedPlanId != currentPlanId)
            FluidPressButton(
              width: double.infinity,
              height: 56,
              borderRadius: 16,
              topColor: hexToColor('#5B5D9E'),
              bottomColor: hexToColor('#424376'),
              borderColor: hexToColor('#363865'),
              borderWidth: 2,
              onPressed: state.maybeWhen(
                processing: (_) => null,
                orElse:
                    () => () async {
                      if (_selectedPlanId != null) {
                        cubit.subscribeToPlan(_selectedPlanId!);
                      }
                    },
              ),
              child:
                  () => Center(
                    child: state.maybeWhen(
                      processing:
                          (_) => const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          ),
                      orElse:
                          () => Text(
                            selectedPlan?.id == 'free'
                                ? 'Choose Plan'
                                : 'Subscribe Now',
                            style: const TextStyle(
                              fontFamily: 'PlaypenSans',
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                    ),
                  ),
            ),

          const SizedBox(height: 24),

          // Terms and conditions
          Text(
            'By subscribing, you agree to our Terms of Service and Privacy Policy. '
            'Subscriptions auto-renew unless cancelled.',
            style: TextStyle(
              fontFamily: 'PlaypenSans',
              fontSize: 12,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentSubscriptionCard(
    BuildContext context,
    bool isMobile,
    String? currentPlanId,
    String? subscriptionId,
    DateTime? expiryDate,
  ) {
    final cubit = context.read<SubscriptionCubitNew>();
    final currentPlan =
        currentPlanId != null ? cubit.getPlanById(currentPlanId) : null;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: hexToColor('#424376').withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: hexToColor('#424376'), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.check_circle, color: hexToColor('#424376'), size: 24),
              const SizedBox(width: 8),
              Text(
                'Active Subscription',
                style: TextStyle(
                  fontFamily: 'PlaypenSans',
                  fontSize: isMobile ? 16 : 18,
                  fontWeight: FontWeight.w700,
                  color: hexToColor('#424376'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (currentPlan != null) ...[
            Text(
              currentPlan.name,
              style: TextStyle(
                fontFamily: 'PlaypenSans',
                fontSize: isMobile ? 18 : 20,
                fontWeight: FontWeight.w600,
                color: hexToColor('#424376'),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${currentPlan.formattedAmount}/${currentPlan.interval}',
              style: TextStyle(
                fontFamily: 'PlaypenSans',
                fontSize: isMobile ? 14 : 16,
                color: Colors.grey[700],
              ),
            ),
          ],
          if (expiryDate != null) ...[
            const SizedBox(height: 8),
            Text(
              'Renews on: ${_formatDate(expiryDate)}',
              style: TextStyle(
                fontFamily: 'PlaypenSans',
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ],
          const SizedBox(height: 12),
          TextButton(
            onPressed: () {
              if (subscriptionId != null) {
                _showCancelDialog(context, subscriptionId);
              }
            },
            child: const Text(
              'Cancel Subscription',
              style: TextStyle(
                fontFamily: 'PlaypenSans',
                color: Colors.red,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard(
    BuildContext context,
    SubscriptionPlan plan,
    bool isMobile, {
    bool isCurrentPlan = false,
  }) {
    final isSelected = _selectedPlanId == plan.id;
    final isPopular = plan.id == 'starter'; // Mark starter as popular

    return GestureDetector(
      onTap:
          isCurrentPlan
              ? null
              : () {
                setState(() {
                  _selectedPlanId = plan.id;
                });
              },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color:
              isCurrentPlan
                  ? hexToColor('#424376').withOpacity(0.1)
                  : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color:
                isSelected
                    ? hexToColor('#424376')
                    : isCurrentPlan
                    ? hexToColor('#424376')
                    : Colors.grey[300]!,
            width: isSelected || isCurrentPlan ? 3 : 1,
          ),
          boxShadow: [
            if (isSelected || isPopular)
              BoxShadow(
                color: hexToColor('#424376').withOpacity(0.2),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  plan.name,
                  style: TextStyle(
                    fontFamily: 'PlaypenSans',
                    fontSize: isMobile ? 20 : 24,
                    fontWeight: FontWeight.w700,
                    color: hexToColor('#424376'),
                  ),
                ),
                if (isPopular)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: hexToColor('#424376'),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'POPULAR',
                      style: TextStyle(
                        fontFamily: 'PlaypenSans',
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                if (isCurrentPlan)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'CURRENT',
                      style: TextStyle(
                        fontFamily: 'PlaypenSans',
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  plan.formattedAmount,
                  style: TextStyle(
                    fontFamily: 'PlaypenSans',
                    fontSize: isMobile ? 32 : 40,
                    fontWeight: FontWeight.w700,
                    color: hexToColor('#424376'),
                  ),
                ),
                const SizedBox(width: 4),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    '/${plan.interval}',
                    style: TextStyle(
                      fontFamily: 'PlaypenSans',
                      fontSize: isMobile ? 16 : 18,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...plan.features.map(
              (feature) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: hexToColor('#424376'),
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        feature,
                        style: TextStyle(
                          fontFamily: 'PlaypenSans',
                          fontSize: isMobile ? 14 : 16,
                          color: Colors.grey[700],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCancelDialog(BuildContext context, String subscriptionId) {
    showDialog(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: const Text(
              'Cancel Subscription',
              style: TextStyle(
                fontFamily: 'PlaypenSans',
                fontWeight: FontWeight.w700,
              ),
            ),
            content: const Text(
              'Are you sure you want to cancel your subscription? '
              'You will lose access to premium features at the end of your billing period.',
              style: TextStyle(fontFamily: 'PlaypenSans'),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text(
                  'Keep Subscription',
                  style: TextStyle(
                    fontFamily: 'PlaypenSans',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                  context.read<SubscriptionCubitNew>().cancelSubscription(
                    subscriptionId,
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                child: const Text(
                  'Cancel',
                  style: TextStyle(
                    fontFamily: 'PlaypenSans',
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
