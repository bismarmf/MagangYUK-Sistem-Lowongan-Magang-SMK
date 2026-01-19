import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:file_picker/file_picker.dart';
import '../models/document_model.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Upload file
  Future<String> uploadFile({
    required Uint8List fileBytes,
    required String fileName,
    required String folder,
  }) async {
    try {
      String filePath = '$folder/$fileName';
      Reference ref = _storage.ref().child(filePath);

      UploadTask uploadTask = ref.putData(fileBytes);
      TaskSnapshot snapshot = await uploadTask;

      String downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print('Error uploading file: $e');
      rethrow;
    }
  }

  // Delete file
  Future<void> deleteFile(String fileUrl) async {
    try {
      Reference ref = _storage.refFromURL(fileUrl);
      await ref.delete();
    } catch (e) {
      print('Error deleting file: $e');
      rethrow;
    }
  }

  // Upload CV
  Future<String> uploadCV(Uint8List fileBytes, String studentId) async {
    String fileName =
        'cv_${studentId}_${DateTime.now().millisecondsSinceEpoch}.pdf';
    return await uploadFile(
      fileBytes: fileBytes,
      fileName: fileName,
      folder: 'cvs',
    );
  }

  // Upload certificate
  Future<String> uploadCertificate(
    Uint8List fileBytes,
    String studentId,
  ) async {
    String fileName =
        'certificate_${studentId}_${DateTime.now().millisecondsSinceEpoch}.pdf';
    return await uploadFile(
      fileBytes: fileBytes,
      fileName: fileName,
      folder: 'certificates',
    );
  }

  // Upload transcript
  Future<String> uploadTranscript(Uint8List fileBytes, String studentId) async {
    String fileName =
        'transcript_${studentId}_${DateTime.now().millisecondsSinceEpoch}.pdf';
    return await uploadFile(
      fileBytes: fileBytes,
      fileName: fileName,
      folder: 'transcripts',
    );
  }

  // Upload profile photo
  Future<String> uploadProfilePhoto(Uint8List fileBytes, String userId) async {
    String fileName =
        'profile_${userId}_${DateTime.now().millisecondsSinceEpoch}.jpg';
    return await uploadFile(
      fileBytes: fileBytes,
      fileName: fileName,
      folder: 'profiles',
    );
  }

  // Upload company logo
  Future<String> uploadCompanyLogo(
    Uint8List fileBytes,
    String companyId,
  ) async {
    String fileName =
        'logo_${companyId}_${DateTime.now().millisecondsSinceEpoch}.png';
    return await uploadFile(
      fileBytes: fileBytes,
      fileName: fileName,
      folder: 'logos',
    );
  }

  // Upload Document (New Phase 1 method)
  Future<DocumentItem?> uploadDocument({
    required String userId,
    required String type, // 'cv', 'surat_pengantar', etc
  }) async {
    try {
      // Pick file
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg'],
        withData: true,
      );

      if (result == null) return null;

      final file = result.files.first;

      // Validate file size (max 5MB)
      if (file.size > 5 * 1024 * 1024) {
        throw Exception('File size exceeds 5MB limit');
      }

      // Upload to Firebase Storage
      final path = 'users/$userId/documents/$type/${file.name}';
      final ref = _storage.ref(path);

      await ref.putData(file.bytes!);
      final url = await ref.getDownloadURL();

      return DocumentItem(
        id: ref.name,
        name: file.name,
        type: type,
        url: url,
        uploadedAt: DateTime.now(),
        sizeInMB: (file.size / (1024 * 1024)).toInt(),
      );
    } catch (e) {
      print('Error uploading document: $e');
      rethrow;
    }
  }

  // Delete Document
  Future<void> deleteDocument({
    required String userId,
    required String type,
    required String fileName,
  }) async {
    try {
      final ref = _storage.ref('users/$userId/documents/$type/$fileName');
      await ref.delete();
    } catch (e) {
      print('Error deleting document: $e');
      rethrow;
    }
  }
}
