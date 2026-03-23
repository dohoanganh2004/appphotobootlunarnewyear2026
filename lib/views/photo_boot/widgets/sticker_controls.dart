import 'package:flutter/material.dart';
import 'package:app_photo_boot_tet_2026/theme/app_theme.dart';
import '../ui_models/canvas_sticker.dart';

class StickerControls extends StatelessWidget {
  final CanvasSticker sticker;
  final VoidCallback onZoomOut;
  final VoidCallback onZoomIn;
  final VoidCallback onRotateLeft;
  final VoidCallback onRotateRight;
  final VoidCallback onDelete;

  const StickerControls({
    Key? key,
    required this.sticker,
    required this.onZoomOut,
    required this.onZoomIn,
    required this.onRotateLeft,
    required this.onRotateRight,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        border: Border(
          top: BorderSide(color: Colors.blue.shade100),
          bottom: BorderSide(color: Colors.blue.shade100),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _ControlButton(
            icon: Icons.remove_rounded,
            onTap: onZoomOut,
            color: Colors.blue,
          ),
          _ScaleLabel(value: '${(sticker.scale * 100).toInt()}%'),
          _ControlButton(
            icon: Icons.add_rounded,
            onTap: onZoomIn,
            color: Colors.blue,
          ),
          const _Divider(),
          _ControlButton(
            icon: Icons.rotate_left_rounded,
            onTap: onRotateLeft,
            color: Colors.indigo,
          ),
          _ControlButton(
            icon: Icons.rotate_right_rounded,
            onTap: onRotateRight,
            color: Colors.indigo,
          ),
          const _Divider(),
          _ControlButton(
            icon: Icons.delete_rounded,
            onTap: onDelete,
            color: AppTheme.primaryRed,
          ),
        ],
      ),
    );
  }
}

class TextControls extends StatelessWidget {
  final dynamic textItem;
  final VoidCallback onDecreaseFontSize;
  final VoidCallback onIncreaseFontSize;
  final VoidCallback onRotateLeft;
  final VoidCallback onRotateRight;
  final Function(Color) onColorSelected;
  final VoidCallback onDelete;

  const TextControls({
    Key? key,
    required this.textItem,
    required this.onDecreaseFontSize,
    required this.onIncreaseFontSize,
    required this.onRotateLeft,
    required this.onRotateRight,
    required this.onColorSelected,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = [
      Colors.white,
      Colors.black,
      AppTheme.primaryRed,
      Colors.blue,
      Colors.green,
      AppTheme.accentGold,
      Colors.orange,
      Colors.pink,
      Colors.purple,
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.purple.shade50,
        border: Border(
          top: BorderSide(color: Colors.purple.shade100),
          bottom: BorderSide(color: Colors.purple.shade100),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _ControlButton(
                icon: Icons.text_decrease_rounded,
                onTap: onDecreaseFontSize,
                color: Colors.purple,
              ),
              _ScaleLabel(value: '${textItem.fontSize.toInt()}px'),
              _ControlButton(
                icon: Icons.text_increase_rounded,
                onTap: onIncreaseFontSize,
                color: Colors.purple,
              ),
              const _Divider(),
              _ControlButton(
                icon: Icons.rotate_left_rounded,
                onTap: onRotateLeft,
                color: Colors.indigo,
              ),
              _ControlButton(
                icon: Icons.rotate_right_rounded,
                onTap: onRotateRight,
                color: Colors.indigo,
              ),
              const _Divider(),
              _ControlButton(
                icon: Icons.delete_rounded,
                onTap: onDelete,
                color: AppTheme.primaryRed,
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 36,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: colors.length,
              itemBuilder: (context, index) {
                final color = colors[index];
                final isSelected = textItem.color == color;
                return GestureDetector(
                  onTap: () => onColorSelected(color),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: isSelected ? 36 : 32,
                    height: isSelected ? 36 : 32,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? Colors.purple : Colors.grey.shade300,
                        width: isSelected ? 3 : 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: color.withOpacity(0.4),
                          blurRadius: isSelected ? 6 : 2,
                        ),
                      ],
                    ),
                    child: isSelected
                        ? Icon(Icons.check_rounded,
                            size: 16,
                            color: color == Colors.white || color == AppTheme.accentGold
                                ? Colors.black
                                : Colors.white)
                        : null,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Shared small widgets
class _ControlButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color color;

  const _ControlButton(
      {required this.icon, required this.onTap, required this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 20, color: color),
      ),
    );
  }
}

class _ScaleLabel extends StatelessWidget {
  final String value;
  const _ScaleLabel({required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Text(
        value,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 13,
        ),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 24,
      color: Colors.grey.shade300,
    );
  }
}
