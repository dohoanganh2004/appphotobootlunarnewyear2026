import 'package:flutter/material.dart';
import 'package:app_photo_boot_tet_2026/domain/entities/text.dart' as entity;


class CanvasText {
  String content;
  Offset position;
  double fontSize;
  Color color;
  double rotation;

  CanvasText({
    required this.content,
    this.position = const Offset(150, 150),
    this.fontSize = 24.0,
    this.color = Colors.white,
    this.rotation = 0.0,
  });


  entity.Text toEntity(int projectId) {
    return entity.Text(
      id: 0,
      projectId: projectId,
      content: content,
      x: position.dx,
      y: position.dy,
      fontSize: fontSize,
      color: _colorToHex(color),
      rotation: rotation,
    );
  }


  factory CanvasText.fromEntity(entity.Text text) {
    return CanvasText(
      content: text.content,
      position: Offset(text.x, text.y),
      fontSize: text.fontSize,
      color: _hexToColor(text.color),
      rotation: text.rotation,
    );
  }


  static String _colorToHex(Color color) {
    return '#${color.value.toRadixString(16).padLeft(8, '0').substring(2)}';
  }


  static Color _hexToColor(String hex) {
    final hexCode = hex.replaceAll('#', '');
    return Color(int.parse('FF$hexCode', radix: 16));
  }
}
