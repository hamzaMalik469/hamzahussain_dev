// File: lib/repositories/experience_repository.dart

import 'package:hamza_hussain_dev/core/constants/firestore_constants.dart';
import 'package:hamza_hussain_dev/models/experience_model.dart';
import 'package:hamza_hussain_dev/services/firebase_service.dart';

class ExperienceRepository {
  final FirebaseService firebaseService;

  const ExperienceRepository({required this.firebaseService});

  Future<List<ExperienceModel>> getExperience() async {
    try {
      final snapshot = await firebaseService.getCollection(
        collection: FirestoreConstants.experienceCollection,
        orderBy: FirestoreConstants.fieldOrder,
      );

      return snapshot.docs
          .map((doc) => ExperienceModel.fromMap(doc.id, doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch experience: $e');
    }
  }

  Stream<List<ExperienceModel>> streamExperience() {
    return firebaseService
        .streamCollection(
          collection: FirestoreConstants.experienceCollection,
          orderBy: FirestoreConstants.fieldOrder,
        )
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => ExperienceModel.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Future<void> addExperience(ExperienceModel experience) async {
    await firebaseService.addDocument(
      collection: FirestoreConstants.experienceCollection,
      data: experience.toMap(),
    );
  }

  Future<void> updateExperience(ExperienceModel experience) async {
    await firebaseService.updateDocument(
      collection: FirestoreConstants.experienceCollection,
      docId: experience.id,
      data: experience.toMap(),
    );
  }

  Future<void> deleteExperience(String id) async {
    await firebaseService.deleteDocument(
      collection: FirestoreConstants.experienceCollection,
      docId: id,
    );
  }
}
