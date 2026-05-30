import 'package:equatable/equatable.dart';

class GiftIdea extends Equatable {
  const GiftIdea({
    required this.id,
    required this.title,
    required this.reason,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String reason;
  final DateTime createdAt;

  @override
  List<Object?> get props => [id, title, reason, createdAt];
}
