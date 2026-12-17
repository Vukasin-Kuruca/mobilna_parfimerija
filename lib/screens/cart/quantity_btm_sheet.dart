import 'package:flutter/material.dart';
import 'package:mobilna_parfimerija/consts/app_colors.dart';
import 'package:mobilna_parfimerija/consts/app_constants.dart';
import 'package:mobilna_parfimerija/widgets/subtitle_text.dart';

class QuantityBottomSheetWidget extends StatelessWidget {
  const QuantityBottomSheetWidget({super.key, required this.current});

  final int current;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 16),
          Container(
            height: 5,
            width: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: AppColors.cream.withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 12),
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: AppConstants.maxQuantity,
              itemBuilder: (context, index) {
                final value = index + 1;
                return ListTile(
                  onTap: () => Navigator.pop(context, value),
                  title: Center(
                    child: SubtitleTextWidget(
                      label: '$value',
                      fontWeight:
                          value == current ? FontWeight.w700 : FontWeight.w400,
                      color: value == current ? AppColors.babyBlue : null,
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
