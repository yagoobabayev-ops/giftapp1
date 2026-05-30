import 'package:equatable/equatable.dart';

class AppUser extends Equatable {
  const AppUser({
    required this.id,
    this.email,
    this.isAnonymous = false,
  });

  final String id;
  final String? email;
  final bool isAnonymous;

  @override
  List<Object?> get props => [id, email, isAnonymous];
}
