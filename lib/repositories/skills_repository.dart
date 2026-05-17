// File: lib/repositories/skills_repository.dart

import 'package:hamza_hussain_dev/core/constants/firestore_constants.dart';
import 'package:hamza_hussain_dev/models/skill_model.dart';
import 'package:hamza_hussain_dev/services/firebase_service.dart';

class SkillsRepository {
  final FirebaseService firebaseService;

  const SkillsRepository({required this.firebaseService});

  Future<List<SkillModel>> getSkills() async {
    try {
      final snapshot = await firebaseService.getCollection(
        collection: FirestoreConstants.skillsCollection,
        orderBy: FirestoreConstants.fieldOrder,
      );

      return snapshot.docs
          .map((doc) => SkillModel.fromMap(doc.id, doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch skills: $e');
    }
  }

  Stream<List<SkillModel>> streamSkills() {
    return firebaseService
        .streamCollection(
          collection: FirestoreConstants.skillsCollection,
          orderBy: FirestoreConstants.fieldOrder,
        )
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => SkillModel.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Future<void> addSkill(SkillModel skill) async {
    await firebaseService.addDocument(
      collection: FirestoreConstants.skillsCollection,
      data: skill.toMap(),
    );
  }

  Future<void> updateSkill(SkillModel skill) async {
    await firebaseService.updateDocument(
      collection: FirestoreConstants.skillsCollection,
      docId: skill.id,
      data: skill.toMap(),
    );
  }

  Future<void> deleteSkill(String skillId) async {
    await firebaseService.deleteDocument(
      collection: FirestoreConstants.skillsCollection,
      docId: skillId,
    );
  }
}
