import 'dart:io';
import 'package:flutter/material.dart';
import '../ui_models/canvas_sticker.dart';

class StickerWidget extends StatelessWidget {
  final CanvasSticker sticker;
  final int index;
  final bool isSelected;
  final VoidCallback onTap;
  final Function(DragUpdateDetails) onPanUpdate;
  final VoidCallback onDelete;

  const StickerWidget({
    Key? key,
    required this.sticker,
    required this.index,
    required this.isSelected,
    required this.onTap,
    required this.onPanUpdate,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: sticker.position.dx,
      top: sticker.position.dy,
      child: Listener(
        onPointerDown: (_) => onTap(),
        onPointerMove: (event) {
          onPanUpdate(DragUpdateDetails(
            globalPosition: event.position,
            delta: event.delta,
          ));
        },
        child: MouseRegion(
          cursor: SystemMouseCursors.move,
          child: Transform.rotate(
            angle: sticker.rotation,
            child: Transform.scale(
              scale: sticker.scale,
              child: Container(
                decoration: isSelected
                    ? BoxDecoration(
                        border: Border.all(color: Colors.blue, width: 2),
                        borderRadius: BorderRadius.circular(8),
                      )
                    : null,
                child: Stack(
                  children: [
                    // Render asset hoặc file tùy chỉnh
                    sticker.isCustom
                        ? Image.file(
                            File(sticker.assetPath),
                            width: 100,
                            height: 100,
                            fit: BoxFit.contain,
                          )
                        : Image.asset(
                            sticker.assetPath,
                            width: 100,
                            height: 100,
                          ),
                    if (isSelected)
                      Positioned(
                        right: 0,
                        top: 0,
                        child: MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: GestureDetector(
                            onTap: onDelete,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.close,
                                size: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
