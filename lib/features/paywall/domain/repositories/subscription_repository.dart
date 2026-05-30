import '../entities/subscription_status.dart';

abstract interface class SubscriptionRepository {
  Future<SubscriptionStatus> getCustomerInfo();
}
