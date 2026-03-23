import 'package:flutter/material.dart';
import 'package:app_photo_boot_tet_2026/domain/entities/sticker.dart';

class CanvasSticker {
  String assetPath;
  Offset position;
  double scale;
  double rotation;

  /// True nếu là file từ device, false nếu là asset
  bool get isCustom => !assetPath.startsWith('assets/');

  CanvasSticker({
    required this.assetPath,
    this.position = const Offset(100, 100),
    this.scale = 1.0,
    this.rotation = 0.0,
  });

  Sticker toEntity(int projectId) {
    return Sticker(
      id: 0,
      projectId: projectId,
      path: assetPath,
      x: position.dx,
      y: position.dy,
      scale: scale,
      rotation: rotation,
    );
  }

  factory CanvasSticker.fromEntity(Sticker sticker) {
    return CanvasSticker(
      assetPath: sticker.path,
      position: Offset(sticker.x, sticker.y),
      scale: sticker.scale,
      rotation: sticker.rotation,
    );
  }
}
