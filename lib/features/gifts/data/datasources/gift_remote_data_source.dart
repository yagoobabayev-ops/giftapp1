import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../models/gift_idea_model.dart';

abstract interface class GiftRemoteDataSource {
  Future<void> saveIdea(GiftIdeaModel idea);
}

class FirestoreGiftRemoteDataSource implements GiftRemoteDataSource {
  const FirestoreGiftRemoteDataSource(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Future<void> saveIdea(GiftIdeaModel idea) {
    return _firestore
        .collection(FirestoreCollections.gifts)
        .doc(idea.id)
        .set(idea.toFirestoreJson());
  }
}
