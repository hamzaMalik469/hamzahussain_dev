// File: lib/services/storage_service.dart

import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

class StorageService {
  final FirebaseStorage storage;
  final _uuid = const Uuid();

  const StorageService({required this.storage});

  /// Upload file bytes to Firebase Storage
  /// Returns the download URL
  Future<String> uploadFile({
    required Uint8List fileBytes,
    required String folder,
    required String fileName,
    String contentType = 'image/jpeg',
  }) async {
    final uniqueFileName = '${_uuid.v4()}_$fileName';
    final ref = storage.ref().child('$folder/$uniqueFileName');

    final uploadTask = await ref.putData(
      fileBytes,
      SettableMetadata(contentType: contentType),
    );

    return await uploadTask.ref.getDownloadURL();
  }

  /// Upload resume PDF
  Future<String> uploadResume({
    required Uint8List fileBytes,
    required String fileName,
  }) async {
    return await uploadFile(
      fileBytes: fileBytes,
      folder: 'resume',
      fileName: fileName,
      contentType: 'application/pdf',
    );
  }

  /// Delete a file by its download URL
  Future<void> deleteFile(String downloadUrl) async {
    try {
      final ref = storage.refFromURL(downloadUrl);
      await ref.delete();
    } catch (e) {
      // File might not exist, ignore
    }
  }

  /// Get upload progress stream
  UploadTask uploadFileWithProgress({
    required Uint8List fileBytes,
    required String folder,
    required String fileName,
    String contentType = 'image/jpeg',
  }) {
    final uniqueFileName = '${_uuid.v4()}_$fileName';
    final ref = storage.ref().child('$folder/$uniqueFileName');
    return ref.putData(fileBytes, SettableMetadata(contentType: contentType));
  }
}
