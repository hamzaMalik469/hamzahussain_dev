// File: lib/repositories/testimonials_repository.dart

import 'package:hamza_hussain_dev/core/constants/firestore_constants.dart';
import 'package:hamza_hussain_dev/models/testimonial_model.dart';
import 'package:hamza_hussain_dev/services/firebase_service.dart';

class TestimonialsRepository {
  final FirebaseService firebaseService;
  const TestimonialsRepository({required this.firebaseService});

  Future<List<TestimonialModel>> getTestimonials() async {
    final snapshot = await firebaseService.getCollection(
      collection: FirestoreConstants.testimonialsCollection,
      orderBy: FirestoreConstants.fieldOrder,
    );
    return snapshot.docs
        .map((doc) => TestimonialModel.fromMap(doc.id, doc.data()))
        .toList();
  }

  Stream<List<TestimonialModel>> streamTestimonials() {
    return firebaseService
        .streamCollection(
          collection: FirestoreConstants.testimonialsCollection,
          orderBy: FirestoreConstants.fieldOrder,
        )
        .map(
          (s) => s.docs
              .map((doc) => TestimonialModel.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Future<void> addTestimonial(TestimonialModel testimonial) async {
    await firebaseService.addDocument(
      collection: FirestoreConstants.testimonialsCollection,
      data: testimonial.toMap(),
    );
  }

  Future<void> updateTestimonial(TestimonialModel testimonial) async {
    await firebaseService.updateDocument(
      collection: FirestoreConstants.testimonialsCollection,
      docId: testimonial.id,
      data: testimonial.toMap(),
    );
  }

  Future<void> deleteTestimonial(String id) async {
    await firebaseService.deleteDocument(
      collection: FirestoreConstants.testimonialsCollection,
      docId: id,
    );
  }
}
