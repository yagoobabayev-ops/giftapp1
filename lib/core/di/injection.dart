import 'package:get_it/get_it.dart';
import 'package:openai_dart/openai_dart.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/gifts/data/datasources/gift_local_data_source.dart';
import '../../features/gifts/data/datasources/openai_gift_data_source.dart';
import '../../features/gifts/data/repositories/gift_repository_impl.dart';
import '../../features/gifts/domain/repositories/gift_repository.dart';
import '../../features/gifts/domain/usecases/generate_gift_ideas.dart';
import '../../features/gifts/domain/usecases/get_gift_history.dart';
import '../../features/paywall/data/datasources/revenuecat_data_source.dart';
import '../../features/paywall/data/repositories/subscription_repository_impl.dart';
import '../../features/paywall/domain/repositories/subscription_repository.dart';
import '../../features/paywall/domain/usecases/get_customer_info.dart';
import '../config/app_config.dart';
import '../local/app_preferences.dart';
import '../network/dio_client.dart';

final sl = GetIt.instance;

Future<void> configureDependencies() async {
  final preferences = await SharedPreferences.getInstance();

  sl
    ..registerLazySingleton<SharedPreferences>(() => preferences)
    ..registerLazySingleton(() => AppPreferences(sl()))
    ..registerLazySingleton(DioClient.new)
    ..registerLazySingleton(
      () => OpenAIClient.withApiKey(AppConfig.openAiApiKey),
    );

  if (AppConfig.revenueCatApiKey.isNotEmpty) {
    await Purchases.configure(
      PurchasesConfiguration(AppConfig.revenueCatApiKey),
    );
  }

  sl
    ..registerLazySingleton<GiftLocalDataSource>(
      () => SharedPreferencesGiftLocalDataSource(sl()),
    )
    ..registerLazySingleton<OpenAiGiftDataSource>(
      () => OpenAiGiftDataSourceImpl(sl()),
    )
    ..registerLazySingleton<GiftRepository>(
      () => GiftRepositoryImpl(sl(), sl()),
    )
    ..registerLazySingleton(() => GenerateGiftIdeas(sl()))
    ..registerLazySingleton(() => GetGiftHistory(sl()))
    ..registerLazySingleton<RevenueCatDataSource>(
      RevenueCatDataSourceImpl.new,
    )
    ..registerLazySingleton<SubscriptionRepository>(
      () => SubscriptionRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetCustomerInfo(sl()));
}
