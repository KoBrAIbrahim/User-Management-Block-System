import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import '../constants/app_constants.dart';

/// Firebase Storage Service
/// Handles image upload and download from Firebase Storage
class FirebaseStorageService {
  final FirebaseStorage _storage;

  FirebaseStorageService({FirebaseStorage? storage})
    : _storage = storage ?? FirebaseStorage.instance;

  /// Get the full URL for an image from Firebase Storage
  ///
  /// [imageName] - The name of the image file (e.g., "osama-2-01.jpg")
  /// Returns the download URL or empty string if not found
  Future<String> getImageUrl(String imageName) async {
    try {
      if (imageName.isEmpty) return '';

      // If it's already a full URL (from reqres.in), return as is
      if (imageName.startsWith('http')) {
        return imageName;
      }

      // Build reference to the image in Firebase Storage
      final ref = _storage.ref().child(
        '${AppConstants.usersImagePath}$imageName',
      );

      // Get download URL
      final url = await ref.getDownloadURL();
      return url;
    } catch (e) {
      // If image not found or error, return empty string
      // This allows the app to show a placeholder
      return '';
    }
  }

  /// Upload an image to Firebase Storage
  ///
  /// [imageFile] - The image file to upload
  /// [imageName] - Optional custom name, if not provided will use file name
  /// Returns the uploaded image name (not the full URL)
  Future<String?> uploadImage(File imageFile, {String? imageName}) async {
    try {
      // Use provided name or generate from file
      final fileName = imageName ?? _generateImageName(imageFile.path);

      // Create reference
      final ref = _storage.ref().child(
        '${AppConstants.usersImagePath}$fileName',
      );

      // Upload file
      final uploadTask = ref.putFile(imageFile);

      // Wait for upload to complete
      final snapshot = await uploadTask;

      // Verify upload succeeded
      if (snapshot.state == TaskState.success) {
        return fileName; // Return just the filename, not the URL
      }

      return null;
    } catch (e) {
      // Handle upload error
      return null;
    }
  }

  /// Delete an image from Firebase Storage
  ///
  /// [imageName] - The name of the image to delete
  Future<bool> deleteImage(String imageName) async {
    try {
      if (imageName.isEmpty || imageName.startsWith('http')) {
        return false;
      }

      final ref = _storage.ref().child(
        '${AppConstants.usersImagePath}$imageName',
      );
      await ref.delete();
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Generate a unique image name
  String _generateImageName(String originalPath) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final extension = originalPath.split('.').last;
    return 'user_${timestamp}.$extension';
  }

  /// Get metadata for an image
  Future<FullMetadata?> getImageMetadata(String imageName) async {
    try {
      if (imageName.isEmpty || imageName.startsWith('http')) {
        return null;
      }

      final ref = _storage.ref().child(
        '${AppConstants.usersImagePath}$imageName',
      );
      return await ref.getMetadata();
    } catch (e) {
      return null;
    }
  }

  /// List all images in the users folder
  Future<List<String>> listImages() async {
    try {
      final ref = _storage.ref().child(AppConstants.usersImagePath);
      final result = await ref.listAll();
      return result.items.map((item) => item.name).toList();
    } catch (e) {
      return [];
    }
  }
}
