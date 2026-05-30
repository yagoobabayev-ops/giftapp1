import 'package:purchases_flutter/purchases_flutter.dart';

import '../../domain/entities/subscription_status.dart';

abstract interface class RevenueCatDataSource {
  Future<SubscriptionStatus> getCustomerInfo();
}

class RevenueCatDataSourceImpl implements RevenueCatDataSource {
  const RevenueCatDataSourceImpl();

  @override
  Future<SubscriptionStatus> getCustomerInfo() async {
    final info = await Purchases.getCustomerInfo();
    final active = info.entitlements.active;

    return SubscriptionStatus(
      isPremium: active.isNotEmpty,
      activeEntitlement: active.keys.firstOrNull,
    );
  }
}
