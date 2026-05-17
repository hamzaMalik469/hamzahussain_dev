// File: lib/repositories/certifications_repository.dart

import 'package:hamza_hussain_dev/core/constants/firestore_constants.dart';
import 'package:hamza_hussain_dev/models/certification_model.dart';
import 'package:hamza_hussain_dev/services/firebase_service.dart';

class CertificationsRepository {
  final FirebaseService firebaseService;
  const CertificationsRepository({required this.firebaseService});

  Future<List<CertificationModel>> getCertifications() async {
    final snapshot = await firebaseService.getCollection(
      collection: FirestoreConstants.certificationsCollection,
      orderBy: FirestoreConstants.fieldOrder,
    );
    return snapshot.docs
        .map((doc) => CertificationModel.fromMap(doc.id, doc.data()))
        .toList();
  }

  Stream<List<CertificationModel>> streamCertifications() {
    return firebaseService
        .streamCollection(
          collection: FirestoreConstants.certificationsCollection,
          orderBy: FirestoreConstants.fieldOrder,
        )
        .map(
          (s) => s.docs
              .map((doc) => CertificationModel.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Future<void> addCertification(CertificationModel cert) async {
    await firebaseService.addDocument(
      collection: FirestoreConstants.certificationsCollection,
      data: cert.toMap(),
    );
  }

  Future<void> updateCertification(CertificationModel cert) async {
    await firebaseService.updateDocument(
      collection: FirestoreConstants.certificationsCollection,
      docId: cert.id,
      data: cert.toMap(),
    );
  }

  Future<void> deleteCertification(String id) async {
    await firebaseService.deleteDocument(
      collection: FirestoreConstants.certificationsCollection,
      docId: id,
    );
  }
}
