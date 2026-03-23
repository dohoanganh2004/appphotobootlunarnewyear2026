import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:app_photo_boot_tet_2026/viewmodels/project/photo_boot_viewmodel.dart';
import 'package:app_photo_boot_tet_2026/helper/photo_helper.dart';
import 'package:app_photo_boot_tet_2026/di.dart';
import 'package:app_photo_boot_tet_2026/theme/app_theme.dart';

import 'ui_models/canvas_sticker.dart';
import 'ui_models/canvas_text.dart';
import 'widgets/image_canvas.dart';
import 'widgets/sticker_selector.dart';
import 'widgets/frame_selector.dart';
import 'widgets/sticker_controls.dart';

class PhotoBootPage extends StatefulWidget {
  final int userId;

  const PhotoBootPage({
    Key? key,
    required this.userId,
  }) : super(key: key);

  @override
  State<PhotoBootPage> createState() => _PhotoBootPageState();
}

class _PhotoBootPageState extends State<PhotoBootPage> {
  final ScreenshotController _screenshotController = ScreenshotController();
  final List<CanvasSticker> _stickers = [];
  final List<CanvasText> _texts = [];
  int? _selectedStickerIndex;
  int? _selectedTextIndex;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PhotoBootViewModel(
        projectRepository: buildProjectRepository(),
        fileHelper: FileHelper(screenshotController: _screenshotController),
      ),
      child: Scaffold(
        appBar: _buildAppBar(),
        body: Consumer<PhotoBootViewModel>(
          builder: (context, viewModel, _) {
            return Column(
              children: [
                // Hiển thị error nếu có
                if (viewModel.error != null) _buildErrorBanner(viewModel.error!),

                // Khu vực hiển thị ảnh
                Expanded(
                  child: ImageCanvas(
                    screenshotController: _screenshotController,
                    selectedImage: viewModel.selectedImage,
                    selectedFrame: viewModel.selectedFrame,
                    stickers: _stickers,
                    texts: _texts,
                    selectedStickerIndex: _selectedStickerIndex,
                    selectedTextIndex: _selectedTextIndex,
                    onCanvasTap: _handleCanvasTap,
                    onStickerTap: _handleStickerTap,
                    onStickerPanUpdate: _handleStickerPanUpdate,
                    onStickerDelete: _handleStickerDelete,
                    onTextTap: _handleTextTap,
                    onTextPanUpdate: _handleTextPanUpdate,
                    onTextDelete: _handleTextDelete,
                  ),
                ),

                // chọn sticker
                StickerSelector(onStickerSelected: _handleStickerSelected),


                if (_selectedStickerIndex != null) _buildStickerControls(),

                // dieu khien tẽt
                if (_selectedTextIndex != null) _buildTextControls(),

                // chon frame
                FrameSelector(
                  selectedFrame: viewModel.selectedFrame,
                  onFrameSelected: viewModel.selectFrame,
                ),

                // nut chon anh
                _buildPickImageButton(viewModel),
              ],
            );
          },
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text('✨ Chỉnh sửa ảnh'),
      actions: [
        Consumer<PhotoBootViewModel>(
          builder: (context, viewModel, _) {
            return IconButton(
              tooltip: 'Thêm chữ',
              icon: const Icon(Icons.text_fields_rounded),
              onPressed: viewModel.selectedImage == null
                  ? null
                  : () => _showAddTextDialog(context),
            );
          },
        ),
        Consumer<PhotoBootViewModel>(
          builder: (context, viewModel, _) {
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: IconButton(
                tooltip: 'Lưu ảnh',
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white.withOpacity(0.2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: viewModel.isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.save_rounded),
                onPressed: viewModel.isLoading
                    ? null
                    : () => _saveProject(context, viewModel),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildErrorBanner(String error) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: Colors.red.shade100,
      child: Row(
        children: [
          Icon(Icons.error_outline, color: Colors.red.shade700, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              error,
              style: TextStyle(color: Colors.red.shade900, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStickerControls() {
    final sticker = _stickers[_selectedStickerIndex!];
    return StickerControls(
      sticker: sticker,
      onZoomOut: () {
        setState(() {
          sticker.scale = (sticker.scale - 0.1).clamp(0.3, 3.0);
        });
      },
      onZoomIn: () {
        setState(() {
          sticker.scale = (sticker.scale + 0.1).clamp(0.3, 3.0);
        });
      },
      onRotateLeft: () {
        setState(() {
          sticker.rotation -= 0.1;
        });
      },
      onRotateRight: () {
        setState(() {
          sticker.rotation += 0.1;
        });
      },
      onDelete: () {
        setState(() {
          _stickers.removeAt(_selectedStickerIndex!);
          _selectedStickerIndex = null;
        });
      },
    );
  }

  Widget _buildTextControls() {
    final textItem = _texts[_selectedTextIndex!];
    return TextControls(
      textItem: textItem,
      onDecreaseFontSize: () {
        setState(() {
          textItem.fontSize = (textItem.fontSize - 2).clamp(12.0, 72.0);
        });
      },
      onIncreaseFontSize: () {
        setState(() {
          textItem.fontSize = (textItem.fontSize + 2).clamp(12.0, 72.0);
        });
      },
      onRotateLeft: () {
        setState(() {
          textItem.rotation -= 0.1;
        });
      },
      onRotateRight: () {
        setState(() {
          textItem.rotation += 0.1;
        });
      },
      onColorSelected: (color) {
        setState(() {
          textItem.color = color;
        });
      },
      onDelete: () {
        setState(() {
          _texts.removeAt(_selectedTextIndex!);
          _selectedTextIndex = null;
        });
      },
    );
  }

  Widget _buildPickImageButton(PhotoBootViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      decoration: AppTheme.toolbarDecoration,
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton.icon(
          onPressed: () => viewModel.pickImage(),
          icon: const Icon(Icons.photo_library_rounded),
          label: Text(
            viewModel.selectedImage == null ? 'Chọn ảnh để bắt đầu' : 'Đổi ảnh',
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.primaryRed,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            elevation: 2,
          ),
        ),
      ),
    );
  }

  // Event handlers
  void _handleCanvasTap() {
    setState(() {
      _selectedStickerIndex = null;
      _selectedTextIndex = null;
    });
  }

  void _handleStickerTap(int index) {
    setState(() {
      _selectedStickerIndex = index;
      _selectedTextIndex = null;
    });
  }

  void _handleStickerPanUpdate(int index, DragUpdateDetails details) {
    setState(() {
      _selectedStickerIndex = index;
      _selectedTextIndex = null;
      _stickers[index].position = Offset(
        _stickers[index].position.dx + details.delta.dx,
        _stickers[index].position.dy + details.delta.dy,
      );
    });
  }

  void _handleStickerDelete(int index) {
    setState(() {
      _stickers.removeAt(index);
      _selectedStickerIndex = null;
    });
  }

  void _handleStickerSelected(String stickerPath) {
    setState(() {
      _stickers.add(CanvasSticker(assetPath: stickerPath));
      _selectedStickerIndex = _stickers.length - 1;
      _selectedTextIndex = null;
    });
  }

  void _handleTextTap(int index) {
    setState(() {
      _selectedTextIndex = index;
      _selectedStickerIndex = null;
    });
  }

  void _handleTextPanUpdate(int index, DragUpdateDetails details) {
    setState(() {
      _selectedTextIndex = index;
      _selectedStickerIndex = null;
      _texts[index].position = Offset(
        _texts[index].position.dx + details.delta.dx,
        _texts[index].position.dy + details.delta.dy,
      );
    });
  }

  void _handleTextDelete(int index) {
    setState(() {
      _texts.removeAt(index);
      _selectedTextIndex = null;
    });
  }

  void _showAddTextDialog(BuildContext context) {
    final textController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.primaryRed.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.text_fields_rounded,
                  color: AppTheme.primaryRed),
            ),
            const SizedBox(width: 12),
            const Text('Thêm chữ'),
          ],
        ),
        content: TextField(
          controller: textController,
          decoration: InputDecoration(
            hintText: 'Nhập nội dung...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppTheme.primaryRed),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: AppTheme.primaryRed, width: 2),
            ),
          ),
          maxLines: 3,
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () {
              if (textController.text.trim().isNotEmpty) {
                setState(() {
                  _texts.add(CanvasText(content: textController.text.trim()));
                  _selectedTextIndex = _texts.length - 1;
                  _selectedStickerIndex = null;
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Thêm'),
          ),
        ],
      ),
    );
  }

  Future<void> _saveProject(
    BuildContext context,
    PhotoBootViewModel viewModel,
  ) async {
    final success = await viewModel.saveProject(widget.userId);

    if (!context.mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đã lưu ảnh thành công!'),
          backgroundColor: Colors.green,
        ),
      );
      viewModel.reset();
      setState(() {
        _stickers.clear();
        _texts.clear();
        _selectedStickerIndex = null;
        _selectedTextIndex = null;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(viewModel.error ?? 'Có lỗi xảy ra'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
