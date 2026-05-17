// File: lib/services/firebase_service.dart

import 'package:cloud_firestore/cloud_firestore.dart';

/// Core Firebase service that abstracts all Firestore operations.
/// All repositories use this service — never call Firestore directly from repositories.
class FirebaseService {
  final FirebaseFirestore firestore;

  const FirebaseService({required this.firestore});

  // ── Single Document Operations ────────────────────────

  /// Fetch a single document snapshot
  Future<DocumentSnapshot<Map<String, dynamic>>> getDocument({
    required String collection,
    required String docId,
  }) async {
    return await firestore.collection(collection).doc(docId).get();
  }

  /// Stream a single document in real-time
  Stream<DocumentSnapshot<Map<String, dynamic>>> streamDocument({
    required String collection,
    required String docId,
  }) {
    return firestore.collection(collection).doc(docId).snapshots();
  }

  /// Set/overwrite a single document
  Future<void> setDocument({
    required String collection,
    required String docId,
    required Map<String, dynamic> data,
    bool merge = true,
  }) async {
    await firestore
        .collection(collection)
        .doc(docId)
        .set(data, SetOptions(merge: merge));
  }

  /// Update specific fields in a document
  Future<void> updateDocument({
    required String collection,
    required String docId,
    required Map<String, dynamic> data,
  }) async {
    data['updatedAt'] = FieldValue.serverTimestamp();
    await firestore.collection(collection).doc(docId).update(data);
  }

  // ── Collection Operations ─────────────────────────────

  /// Fetch all documents from a collection
  Future<QuerySnapshot<Map<String, dynamic>>> getCollection({
    required String collection,
    String? orderBy,
    bool descending = false,
    int? limit,
  }) async {
    Query<Map<String, dynamic>> query = firestore.collection(collection);

    if (orderBy != null) {
      query = query.orderBy(orderBy, descending: descending);
    }

    if (limit != null) {
      query = query.limit(limit);
    }

    return await query.get();
  }

  /// Stream all documents from a collection in real-time
  Stream<QuerySnapshot<Map<String, dynamic>>> streamCollection({
    required String collection,
    String? orderBy,
    bool descending = false,
  }) {
    Query<Map<String, dynamic>> query = firestore.collection(collection);

    if (orderBy != null) {
      query = query.orderBy(orderBy, descending: descending);
    }

    return query.snapshots();
  }

  /// Fetch collection with where clause
  Future<QuerySnapshot<Map<String, dynamic>>> getCollectionWhere({
    required String collection,
    required String field,
    required dynamic isEqualTo,
    String? orderBy,
    bool descending = false,
  }) async {
    Query<Map<String, dynamic>> query = firestore
        .collection(collection)
        .where(field, isEqualTo: isEqualTo);

    if (orderBy != null) {
      query = query.orderBy(orderBy, descending: descending);
    }

    return await query.get();
  }

  /// Add a new document with auto-generated ID
  Future<DocumentReference<Map<String, dynamic>>> addDocument({
    required String collection,
    required Map<String, dynamic> data,
  }) async {
    data['createdAt'] = FieldValue.serverTimestamp();
    data['updatedAt'] = FieldValue.serverTimestamp();
    return await firestore.collection(collection).add(data);
  }

  /// Set a document with a specific ID
  Future<void> setDocumentWithId({
    required String collection,
    required String docId,
    required Map<String, dynamic> data,
  }) async {
    data['createdAt'] = FieldValue.serverTimestamp();
    data['updatedAt'] = FieldValue.serverTimestamp();
    await firestore.collection(collection).doc(docId).set(data);
  }

  /// Delete a document
  Future<void> deleteDocument({
    required String collection,
    required String docId,
  }) async {
    await firestore.collection(collection).doc(docId).delete();
  }

  /// Batch write for multiple operations
  Future<void> batchWrite(
    void Function(WriteBatch batch) operations,
  ) async {
    final batch = firestore.batch();
    operations(batch);
    await batch.commit();
  }

  /// Get a collection reference for custom queries
  CollectionReference<Map<String, dynamic>> collectionRef(String collection) {
    return firestore.collection(collection);
  }

  /// Server timestamp
  FieldValue get serverTimestamp => FieldValue.serverTimestamp();
}