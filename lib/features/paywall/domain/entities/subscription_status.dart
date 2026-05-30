import 'package:equatable/equatable.dart';

class SubscriptionStatus extends Equatable {
  const SubscriptionStatus({
    required this.isPremium,
    this.activeEntitlement,
  });

  final bool isPremium;
  final String? activeEntitlement;

  @override
  List<Object?> get props => [isPremium, activeEntitlement];
}
