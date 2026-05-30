import 'package:firebase_auth/firebase_auth.dart';

import '../models/app_user_model.dart';

abstract interface class AuthRemoteDataSource {
  Stream<AppUserModel?> authStateChanges();

  Future<AppUserModel> signInAnonymously();

  Future<void> signOut();
}

class FirebaseAuthRemoteDataSource implements AuthRemoteDataSource {
  const FirebaseAuthRemoteDataSource(this._firebaseAuth);

  final FirebaseAuth _firebaseAuth;

  @override
  Stream<AppUserModel?> authStateChanges() {
    return _firebaseAuth.authStateChanges().map(
          (user) => user == null ? null : AppUserModel.fromFirebaseUser(user),
        );
  }

  @override
  Future<AppUserModel> signInAnonymously() async {
    final credential = await _firebaseAuth.signInAnonymously();
    return AppUserModel.fromFirebaseUser(credential.user!);
  }

  @override
  Future<void> signOut() => _firebaseAuth.signOut();
}
