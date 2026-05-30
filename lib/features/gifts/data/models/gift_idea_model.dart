import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/gift_idea.dart';

class GiftIdeaModel extends GiftIdea {
  const GiftIdeaModel({
    required super.id,
    required super.title,
    required super.reason,
    required super.createdAt,
  });

  factory GiftIdeaModel.fromJson(Map<String, dynamic> json, String id) {
    final createdAt = json['createdAt'];

    return GiftIdeaModel(
      id: id,
      title: json['title'] as String? ?? '',
      reason: json['reason'] as String? ?? '',
      createdAt: createdAt is Timestamp ? createdAt.toDate() : DateTime.now(),
    );
  }

  factory GiftIdeaModel.fromLocalJson(Map<String, dynamic> json) {
    return GiftIdeaModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      reason: json['reason'] as String? ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toLocalJson() {
    return {
      'id': id,
      'title': title,
      'reason': reason,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  Map<String, dynamic> toFirestoreJson() {
    return {
      'title': title,
      'reason': reason,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory GiftIdeaModel.fromEntity(GiftIdea idea) {
    return GiftIdeaModel(
      id: idea.id,
      title: idea.title,
      reason: idea.reason,
      createdAt: idea.createdAt,
    );
  }
}
