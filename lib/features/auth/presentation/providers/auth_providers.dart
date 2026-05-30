import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/usecases/get_auth_state.dart';
import '../../domain/usecases/sign_in_anonymously.dart';

final authStateProvider = StreamProvider<AppUser?>((ref) {
  return sl<GetAuthState>()();
});

final signInAnonymouslyProvider = Provider<SignInAnonymously>((ref) {
  return sl<SignInAnonymously>();
});
