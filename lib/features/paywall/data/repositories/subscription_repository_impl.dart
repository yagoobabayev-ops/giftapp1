import '../../domain/entities/subscription_status.dart';
import '../../domain/repositories/subscription_repository.dart';
import '../datasources/revenuecat_data_source.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  const SubscriptionRepositoryImpl(this._dataSource);

  final RevenueCatDataSource _dataSource;

  @override
  Future<SubscriptionStatus> getCustomerInfo() => _dataSource.getCustomerInfo();
}
