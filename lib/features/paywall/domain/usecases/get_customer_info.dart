import '../entities/subscription_status.dart';
import '../repositories/subscription_repository.dart';

class GetCustomerInfo {
  const GetCustomerInfo(this._repository);

  final SubscriptionRepository _repository;

  Future<SubscriptionStatus> call() => _repository.getCustomerInfo();
}
