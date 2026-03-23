import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:screenshot/screenshot.dart';
import 'package:gal/gal.dart';
class FileHelper {
  final ScreenshotController screenshotController;
  final ImagePicker _picker = ImagePicker();

  FileHelper({
    required this.screenshotController,
  });

  /// Chọn ảnh từ gallery
  Future<File?> pickImage() async {
    try {
      final picked = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (picked == null) return null;

      return File(picked.path);
    } catch (e) {
      debugPrint("Pick image error: $e");
      return null;
    }
  }

  /// Chụp screenshot widget và trả về bytes
  Future<Uint8List?> captureBytes() async {
    try {
      final bytes = await screenshotController.capture(
        delay: const Duration(milliseconds: 10),
      );

      return bytes;
    } catch (e) {
      debugPrint("Capture error: $e");
      return null;
    }
  }

  /// Chụp và lưu vào thư viện
  Future<bool> saveImageToGallery() async {
    try {
      final bytes = await captureBytes();
      if (bytes == null) return false;

      await Gal.putImageBytes(bytes);
      return true;
    } catch (e) {
      debugPrint("Save image error: $e");
      return false;
    }
  }
}