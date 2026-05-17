// File: lib/repositories/about_repository.dart

import 'package:hamza_hussain_dev/core/constants/firestore_constants.dart';
import 'package:hamza_hussain_dev/models/about_model.dart';
import 'package:hamza_hussain_dev/services/firebase_service.dart';

class AboutRepository {
  final FirebaseService firebaseService;

  const AboutRepository({required this.firebaseService});

  Future<AboutModel?> getAbout() async {
    try {
      final doc = await firebaseService.getDocument(
        collection: FirestoreConstants.aboutCollection,
        docId: FirestoreConstants.singleDocId,
      );

      if (!doc.exists || doc.data() == null) return null;
      return AboutModel.fromMap(doc.data()!);
    } catch (e) {
      throw Exception('Failed to fetch about data: $e');
    }
  }

  Stream<AboutModel?> streamAbout() {
    return firebaseService
        .streamDocument(
          collection: FirestoreConstants.aboutCollection,
          docId: FirestoreConstants.singleDocId,
        )
        .map((doc) {
          if (!doc.exists || doc.data() == null) return null;
          return AboutModel.fromMap(doc.data()!);
        });
  }

  Future<void> updateAbout(AboutModel about) async {
    await firebaseService.setDocument(
      collection: FirestoreConstants.aboutCollection,
      docId: FirestoreConstants.singleDocId,
      data: about.toMap(),
    );
  }
}
