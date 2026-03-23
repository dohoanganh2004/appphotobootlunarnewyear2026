import 'dart:io';
import 'package:flutter/material.dart';
import 'package:screenshot/screenshot.dart';
import '../ui_models/canvas_sticker.dart';
import '../ui_models/canvas_text.dart';
import 'sticker_widget.dart';
import 'text_widget.dart';

class ImageCanvas extends StatelessWidget {
  final ScreenshotController screenshotController;
  final File? selectedImage;
  final String? selectedFrame;
  final List<CanvasSticker> stickers;
  final List<CanvasText> texts;
  final int? selectedStickerIndex;
  final int? selectedTextIndex;
  final VoidCallback onCanvasTap;
  final Function(int) onStickerTap;
  final Function(int, DragUpdateDetails) onStickerPanUpdate;
  final Function(int) onStickerDelete;
  final Function(int) onTextTap;
  final Function(int, DragUpdateDetails) onTextPanUpdate;
  final Function(int) onTextDelete;

  const ImageCanvas({
    Key? key,
    required this.screenshotController,
    required this.selectedImage,
    required this.selectedFrame,
    required this.stickers,
    required this.texts,
    required this.selectedStickerIndex,
    required this.selectedTextIndex,
    required this.onCanvasTap,
    required this.onStickerTap,
    required this.onStickerPanUpdate,
    required this.onStickerDelete,
    required this.onTextTap,
    required this.onTextPanUpdate,
    required this.onTextDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Screenshot(
      controller: screenshotController,
      child: GestureDetector(
        onTap: onCanvasTap,
        child: Container(
          color: Colors.grey.shade200,
          child: Center(
            child: _buildImagePreview(),
          ),
        ),
      ),
    );
  }

  Widget _buildImagePreview() {
    if (selectedImage == null) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.photo, size: 80, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          Text(
            'Chọn ảnh để bắt đầu',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
          ),
        ],
      );
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        // Ảnh gốc
        Image.file(
          selectedImage!,
          fit: BoxFit.contain,
        ),

        // Texts
        ...texts.asMap().entries.map((entry) {
          final index = entry.key;
          final textItem = entry.value;
          return TextItemWidget(
            textItem: textItem,
            index: index,
            isSelected: selectedTextIndex == index,
            onTap: () => onTextTap(index),
            onPanUpdate: (details) => onTextPanUpdate(index, details),
            onDelete: () => onTextDelete(index),
          );
        }).toList(),

        // Stickers
        ...stickers.asMap().entries.map((entry) {
          final index = entry.key;
          final sticker = entry.value;
          return StickerWidget(
            sticker: sticker,
            index: index,
            isSelected: selectedStickerIndex == index,
            onTap: () => onStickerTap(index),
            onPanUpdate: (details) => onStickerPanUpdate(index, details),
            onDelete: () => onStickerDelete(index),
          );
        }).toList(),

        // Frame overlay
        if (selectedFrame != null)
          IgnorePointer(
            child: Image.asset(
              selectedFrame!,
              fit: BoxFit.contain,
            ),
          ),
      ],
    );
  }
}
