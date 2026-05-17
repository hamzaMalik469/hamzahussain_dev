// File: lib/repositories/contact_repository.dart

import 'package:hamza_hussain_dev/core/constants/firestore_constants.dart';
import 'package:hamza_hussain_dev/models/contact_model.dart';
import 'package:hamza_hussain_dev/services/firebase_service.dart';

class ContactRepository {
  final FirebaseService firebaseService;
  const ContactRepository({required this.firebaseService});

  Future<ContactModel?> getContact() async {
    final doc = await firebaseService.getDocument(
      collection: FirestoreConstants.contactCollection,
      docId: FirestoreConstants.singleDocId,
    );
    if (!doc.exists || doc.data() == null) return null;
    return ContactModel.fromMap(doc.data()!);
  }

  Stream<ContactModel?> streamContact() {
    return firebaseService
        .streamDocument(
          collection: FirestoreConstants.contactCollection,
          docId: FirestoreConstants.singleDocId,
        )
        .map((doc) {
          if (!doc.exists || doc.data() == null) return null;
          return ContactModel.fromMap(doc.data()!);
        });
  }

  Future<void> updateContact(ContactModel contact) async {
    await firebaseService.setDocument(
      collection: FirestoreConstants.contactCollection,
      docId: FirestoreConstants.singleDocId,
      data: contact.toMap(),
    );
  }
}
