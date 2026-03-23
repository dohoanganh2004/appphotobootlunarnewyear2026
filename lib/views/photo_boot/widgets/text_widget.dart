import 'package:flutter/material.dart';
import '../ui_models/canvas_text.dart';

class TextItemWidget extends StatelessWidget {
  final CanvasText textItem;
  final int index;
  final bool isSelected;
  final VoidCallback onTap;
  final Function(DragUpdateDetails) onPanUpdate;
  final VoidCallback onDelete;

  const TextItemWidget({
    Key? key,
    required this.textItem,
    required this.index,
    required this.isSelected,
    required this.onTap,
    required this.onPanUpdate,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: textItem.position.dx,
      top: textItem.position.dy,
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
            angle: textItem.rotation,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: isSelected
                  ? BoxDecoration(
                      border: Border.all(color: Colors.blue, width: 2),
                      borderRadius: BorderRadius.circular(4),
                    )
                  : null,
              child: Stack(
                children: [
                  // Text với viền đen để dễ đọc
                  Text(
                    textItem.content,
                    style: TextStyle(
                      fontSize: textItem.fontSize,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    textItem.content,
                    style: TextStyle(
                      fontSize: textItem.fontSize,
                      color: textItem.color,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          offset: const Offset(1, 1),
                          blurRadius: 2,
                          color: Colors.black.withOpacity(0.5),
                        ),
                      ],
                    ),
                  ),
                  if (isSelected)
                    Positioned(
                      right: -8,
                      top: -8,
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
    );
  }
}
