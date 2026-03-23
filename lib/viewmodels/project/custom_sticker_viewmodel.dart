import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

/// Quản lý danh sách sticker tùy chỉnh do user tạo
/// Sticker tùy chỉnh được lưu vào app documents, không lưu DB
class CustomStickerViewModel extends ChangeNotifier {
  final ImagePicker _picker = ImagePicker();

  final List<String> _customStickerPaths = [];
  bool _isLoading = false;
  String? _error;

  List<String> get customStickerPaths => List.unmodifiable(_customStickerPaths);
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Chọn ảnh từ gallery và lưu vào app documents làm sticker
  Future<void> createStickerFromGallery() async {
    _error = null;
    _isLoading = true;
    notifyListeners();

    try {
      final picked = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 90,
      );

      if (picked == null) {
        _isLoading = false;
        notifyListeners();
        return;
      }

      // Lưu vào app documents
      final savedPath = await _saveToDocuments(File(picked.path));
      _customStickerPaths.add(savedPath);
    } catch (e) {
      _error = 'Không thể tạo sticker: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Xóa sticker tùy chỉnh
  Future<void> deleteCustomSticker(String path) async {
    try {
      final file = File(path);
      if (await file.exists()) await file.delete();
      _customStickerPaths.remove(path);
      notifyListeners();
    } catch (e) {
      _error = 'Không thể xóa sticker: $e';
      notifyListeners();
    }
  }

  Future<String> _saveToDocuments(File source) async {
    final dir = await getApplicationDocumentsDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final dest = File('${dir.path}/custom_sticker_$timestamp.png');
    await source.copy(dest.path);
    return dest.path;
  }
}
