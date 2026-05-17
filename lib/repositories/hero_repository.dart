// File: lib/repositories/hero_repository.dart

import 'package:hamza_hussain_dev/core/constants/firestore_constants.dart';
import 'package:hamza_hussain_dev/models/hero_model.dart';
import 'package:hamza_hussain_dev/services/firebase_service.dart';

class HeroRepository {
  final FirebaseService firebaseService;

  const HeroRepository({required this.firebaseService});

  Future<HeroModel?> getHero() async {
    try {
      final doc = await firebaseService.getDocument(
        collection: FirestoreConstants.heroCollection,
        docId: FirestoreConstants.singleDocId,
      );

      if (!doc.exists || doc.data() == null) return null;
      return HeroModel.fromMap(doc.data()!);
    } catch (e) {
      throw Exception('Failed to fetch hero data: $e');
    }
  }

  Stream<HeroModel?> streamHero() {
    return firebaseService
        .streamDocument(
          collection: FirestoreConstants.heroCollection,
          docId: FirestoreConstants.singleDocId,
        )
        .map((doc) {
          if (!doc.exists || doc.data() == null) return null;
          return HeroModel.fromMap(doc.data()!);
        });
  }

  Future<void> updateHero(HeroModel hero) async {
    await firebaseService.setDocument(
      collection: FirestoreConstants.heroCollection,
      docId: FirestoreConstants.singleDocId,
      data: hero.toMap(),
    );
  }
}
