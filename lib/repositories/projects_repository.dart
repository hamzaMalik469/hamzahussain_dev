// File: lib/repositories/projects_repository.dart

import 'package:hamza_hussain_dev/core/constants/firestore_constants.dart';
import 'package:hamza_hussain_dev/models/project_model.dart';
import 'package:hamza_hussain_dev/services/firebase_service.dart';

class ProjectsRepository {
  final FirebaseService firebaseService;

  const ProjectsRepository({required this.firebaseService});

  Future<List<ProjectModel>> getProjects() async {
    try {
      final snapshot = await firebaseService.getCollection(
        collection: FirestoreConstants.projectsCollection,
        orderBy: FirestoreConstants.fieldOrder,
      );

      return snapshot.docs
          .map((doc) => ProjectModel.fromMap(doc.id, doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch projects: $e');
    }
  }

  Future<List<ProjectModel>> getFeaturedProjects() async {
    try {
      final snapshot = await firebaseService.getCollectionWhere(
        collection: FirestoreConstants.projectsCollection,
        field: FirestoreConstants.fieldFeatured,
        isEqualTo: true,
        orderBy: FirestoreConstants.fieldOrder,
      );

      return snapshot.docs
          .map((doc) => ProjectModel.fromMap(doc.id, doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch featured projects: $e');
    }
  }

  Future<ProjectModel?> getProjectById(String id) async {
    try {
      final doc = await firebaseService.getDocument(
        collection: FirestoreConstants.projectsCollection,
        docId: id,
      );

      if (!doc.exists || doc.data() == null) return null;
      return ProjectModel.fromMap(doc.id, doc.data()!);
    } catch (e) {
      throw Exception('Failed to fetch project: $e');
    }
  }

  Stream<List<ProjectModel>> streamProjects() {
    return firebaseService
        .streamCollection(
          collection: FirestoreConstants.projectsCollection,
          orderBy: FirestoreConstants.fieldOrder,
        )
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => ProjectModel.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Future<void> addProject(ProjectModel project) async {
    await firebaseService.addDocument(
      collection: FirestoreConstants.projectsCollection,
      data: project.toMap(),
    );
  }

  Future<void> updateProject(ProjectModel project) async {
    await firebaseService.updateDocument(
      collection: FirestoreConstants.projectsCollection,
      docId: project.id,
      data: project.toMap(),
    );
  }

  Future<void> deleteProject(String projectId) async {
    await firebaseService.deleteDocument(
      collection: FirestoreConstants.projectsCollection,
      docId: projectId,
    );
  }
}
