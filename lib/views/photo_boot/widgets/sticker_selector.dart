import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_photo_boot_tet_2026/theme/app_theme.dart';
import 'package:app_photo_boot_tet_2026/viewmodels/project/custom_sticker_viewmodel.dart';

class StickerSelector extends StatelessWidget {
  final Function(String) onStickerSelected;

  const StickerSelector({Key? key, required this.onStickerSelected})
      : super(key: key);

  static const _assetStickers = [
    'assets/images/stickers/cay_dao.png',
    'assets/images/stickers/phao.png',
    'assets/images/stickers/trang_tri.png',
  ];

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CustomStickerViewModel(),
      child: Consumer<CustomStickerViewModel>(
        builder: (context, vm, _) {
          return Container(
            height: 104,
            decoration: AppTheme.toolbarDecoration,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: [
                      const Icon(Icons.emoji_emotions_rounded,
                          size: 14, color: AppTheme.primaryRed),
                      const SizedBox(width: 4),
                      Text(
                        'Stickers',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.primaryRed,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Expanded(
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    children: [
                      _buildCreateButton(context, vm),
                      ..._assetStickers.map((p) => _buildAssetItem(p)),
                      ...vm.customStickerPaths
                          .map((p) => _buildCustomItem(context, p, vm)),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCreateButton(BuildContext context, CustomStickerViewModel vm) {
    return GestureDetector(
      onTap: vm.isLoading ? null : () => vm.createStickerFromGallery(),
      child: Container(
        width: 62,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppTheme.primaryRed.withOpacity(0.1),
              AppTheme.accentGold.withOpacity(0.15),
            ],
          ),
          border: Border.all(color: AppTheme.primaryRed.withOpacity(0.4)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: vm.isLoading
            ? const Center(
                child: SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: AppTheme.primaryRed),
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.add_photo_alternate_rounded,
                      color: AppTheme.primaryRed, size: 22),
                  const SizedBox(height: 2),
                  Text(
                    'Tạo',
                    style: TextStyle(
                      fontSize: 10,
                      color: AppTheme.primaryRed,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildAssetItem(String path) {
    return GestureDetector(
      onTap: () => onStickerSelected(path),
      child: Container(
        width: 62,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey.shade200),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(11),
          child: Image.asset(path, fit: BoxFit.contain),
        ),
      ),
    );
  }

  Widget _buildCustomItem(
      BuildContext context, String path, CustomStickerViewModel vm) {
    return GestureDetector(
      onTap: () => onStickerSelected(path),
      onLongPress: () => _showDeleteDialog(context, path, vm),
      child: Stack(
        children: [
          Container(
            width: 62,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: AppTheme.accentGold.withOpacity(0.6)),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.accentGold.withOpacity(0.2),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(11),
              child: Image.file(File(path), fit: BoxFit.contain),
            ),
          ),
          Positioned(
            top: 2,
            right: 6,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              decoration: BoxDecoration(
                color: AppTheme.accentGold,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text('My',
                  style: TextStyle(
                      fontSize: 8,
                      color: Colors.white,
                      fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(
      BuildContext context, String path, CustomStickerViewModel vm) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Xóa sticker?'),
        content: const Text('Bạn có muốn xóa sticker tùy chỉnh này không?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Hủy')),
          ElevatedButton(
            style:
                ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryRed),
            onPressed: () {
              vm.deleteCustomSticker(path);
              Navigator.pop(context);
            },
            child:
                const Text('Xóa', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
