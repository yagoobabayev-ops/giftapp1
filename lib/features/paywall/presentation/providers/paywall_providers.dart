import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection.dart';
import '../../domain/entities/subscription_status.dart';
import '../../domain/usecases/get_customer_info.dart';

final subscriptionStatusProvider = FutureProvider<SubscriptionStatus>((ref) {
  return sl<GetCustomerInfo>()();
});
