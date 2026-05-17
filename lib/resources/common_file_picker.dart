import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';

class CommonFilePicker {
  static final ImagePicker _imagePicker = ImagePicker();

  /// Pick an image from gallery or camera
  static Future<File?> pickImage({bool fromCamera = false}) async {
    try {
      if (kIsWeb) {
        // Web does not support File from path directly
        final XFile? pickedFile = await _imagePicker.pickImage(
          source: fromCamera ? ImageSource.camera : ImageSource.gallery,
        );
        return pickedFile != null ? File(pickedFile.name) : null;
      } else {
        final XFile? pickedFile = await _imagePicker.pickImage(
          source: fromCamera ? ImageSource.camera : ImageSource.gallery,
          imageQuality: 85,
        );
        if (pickedFile != null) {
          return File(pickedFile.path);
        }
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
    return null;
  }

  /// Pick multiple images
  static Future<List<File>> pickMultipleImages() async {
    try {
      final List<XFile> pickedFiles = await _imagePicker.pickMultiImage(
        imageQuality: 85,
      );
      return pickedFiles.map((x) => File(x.path)).toList();
    } catch (e) {
      debugPrint("Error picking multiple images: $e");
      return [];
    }
  }

  /// Pick a single file (pdf, doc, etc.)
  static Future<PlatformFile?> pickFile({List<String>? allowedExtensions}) async {
    allowedExtensions ??= ['pdf', 'doc','png','jpg','xls'];
    try {
      final result = await FilePicker.pickFiles(
        type: allowedExtensions != null ? FileType.custom : FileType.any,
        allowedExtensions: allowedExtensions,
        withData: true,
      );
      if (result != null && result.files.isNotEmpty) {
        return result.files.single;
      }
    } catch (e) {
      debugPrint("Error picking file: $e");
    }
    return null;
  }

  /// Pick multiple files
  static Future<List<PlatformFile>> pickMultipleFiles({List<String>? allowedExtensions}) async {
    try {
      FilePickerResult? result = await FilePicker.pickFiles(
        allowMultiple: true,
        type: allowedExtensions != null ? FileType.custom : FileType.any,
        allowedExtensions: allowedExtensions,
        withData: true,
      );

      if (result != null && result.files.isNotEmpty) {
        return result.files;
      }
    } catch (e) {
      debugPrint("Error picking multiple files: $e");
    }
    return [];
  }
}
