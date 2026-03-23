import 'package:flutter/material.dart';
import 'package:app_photo_boot_tet_2026/theme/app_theme.dart';

class FrameSelector extends StatelessWidget {
  final String? selectedFrame;
  final Function(String?) onFrameSelected;

  const FrameSelector(
      {Key? key, required this.selectedFrame, required this.onFrameSelected})
      : super(key: key);

  static const _frames = [
    null,
    'assets/images/frames/frame_1.png',
    'assets/images/frames/frame_2.png',
    'assets/images/frames/frame_3.png',
  ];

  @override
  Widget build(BuildContext context) {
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
                const Icon(Icons.crop_free_rounded,
                    size: 14, color: AppTheme.primaryRed),
                const SizedBox(width: 4),
                Text(
                  'Frames',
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
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: _frames.length,
              itemBuilder: (context, index) {
                final frame = _frames[index];
                final isSelected = selectedFrame == frame;

                return GestureDetector(
                  onTap: () => onFrameSelected(frame),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 62,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppTheme.primaryRed.withOpacity(0.08)
                          : Colors.white,
                      border: Border.all(
                        color: isSelected
                            ? AppTheme.primaryRed
                            : Colors.grey.shade200,
                        width: isSelected ? 2.5 : 1,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppTheme.primaryRed.withOpacity(0.2),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                    ),
                    child: frame == null
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.block_rounded,
                                  size: 20,
                                  color: isSelected
                                      ? AppTheme.primaryRed
                                      : Colors.grey.shade400),
                              const SizedBox(height: 2),
                              Text(
                                'Không',
                                style: TextStyle(
                                  fontSize: 9,
                                  color: isSelected
                                      ? AppTheme.primaryRed
                                      : Colors.grey.shade500,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(11),
                            child: Image.asset(frame, fit: BoxFit.cover),
                          ),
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
