import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/repositories/iproject_repository.dart';
import 'package:app_photo_boot_tet_2026/domain/entities/project.dart';
import 'package:app_photo_boot_tet_2026/helper/photo_helper.dart';

class PhotoBootViewModel extends ChangeNotifier {
  final IProjectRepository projectRepository;
  final FileHelper fileHelper;

  PhotoBootViewModel({
    required this.projectRepository,
    required this.fileHelper,
  });

  File? _selectedImage;
  String? _selectedFrame;
  bool _isLoading = false;
  String? _error;

  File? get selectedImage => _selectedImage;
  String? get selectedFrame => _selectedFrame;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Chọn ảnh từ gallery
  Future<void> pickImage() async {
    _error = null;
    final image = await fileHelper.pickImage();
    if (image != null) {
      _selectedImage = image;
      notifyListeners();
    }
  }

  // Chọn frame
  void selectFrame(String? framePath) {
    _selectedFrame = framePath;
    notifyListeners();
  }


  Future<bool> saveProject(int userId) async {
    if (_selectedImage == null) {
      _error = "Vui lòng chọn ảnh trước";
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Capture screenshot
      final bytes = await fileHelper.captureBytes();
      if (bytes == null) {
        throw Exception("Không thể chụp ảnh");
      }

      // Lưu file vào thư mục app
      final savedPath = await _saveImageToFile(bytes);

      // Tạo project entity
      final project = Project(
        id: 0,
        userId: userId,
        imagePath: savedPath,
        framePath: _selectedFrame,
        createdAt: DateTime.now(),
      );

      // Lưu vào DB
      await projectRepository.createProject(project);

      // Lưu vào gallery
      await fileHelper.saveImageToGallery();

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Lưu bytes thành file
  Future<String> _saveImageToFile(Uint8List bytes) async {
    final directory = await getApplicationDocumentsDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final filePath = '${directory.path}/photo_$timestamp.png';
    final file = File(filePath);
    await file.writeAsBytes(bytes);
    return filePath;
  }

  // Reset state
  void reset() {
    _selectedImage = null;
    _selectedFrame = null;
    _error = null;
    notifyListeners();
  }
}
