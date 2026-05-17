// File: lib/repositories/services_repository.dart

import 'package:hamza_hussain_dev/core/constants/firestore_constants.dart';
import 'package:hamza_hussain_dev/models/service_model.dart';
import 'package:hamza_hussain_dev/services/firebase_service.dart';

class ServicesRepository {
  final FirebaseService firebaseService;
  const ServicesRepository({required this.firebaseService});

  Future<List<ServiceModel>> getServices() async {
    final snapshot = await firebaseService.getCollection(
      collection: FirestoreConstants.servicesCollection,
      orderBy: FirestoreConstants.fieldOrder,
    );
    return snapshot.docs
        .map((doc) => ServiceModel.fromMap(doc.id, doc.data()))
        .toList();
  }

  Stream<List<ServiceModel>> streamServices() {
    return firebaseService
        .streamCollection(
          collection: FirestoreConstants.servicesCollection,
          orderBy: FirestoreConstants.fieldOrder,
        )
        .map(
          (s) => s.docs
              .map((doc) => ServiceModel.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Future<void> addService(ServiceModel service) async {
    await firebaseService.addDocument(
      collection: FirestoreConstants.servicesCollection,
      data: service.toMap(),
    );
  }

  Future<void> updateService(ServiceModel service) async {
    await firebaseService.updateDocument(
      collection: FirestoreConstants.servicesCollection,
      docId: service.id,
      data: service.toMap(),
    );
  }

  Future<void> deleteService(String id) async {
    await firebaseService.deleteDocument(
      collection: FirestoreConstants.servicesCollection,
      docId: id,
    );
  }
}
