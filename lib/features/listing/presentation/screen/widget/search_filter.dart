import 'package:flutter/material.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';
import '../../../../../widgets/custom_text.dart';
import '../../../../../widgets/primary_button.dart';
import 'filter_bottom_sheet.dart';

class SearchFilter extends StatelessWidget {
  const SearchFilter({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          child: TextFormField(
            decoration: InputDecoration(
              hintText: 'Search...',
              prefixIcon: Padding(
                padding: const EdgeInsets.all(10.0),
                child: CustomImage(
                  path: KImages.search,
                  width: 18,
                  height: 18,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
        Utils.horizontalSpace(12.0),
        GestureDetector(
          onTap: () {
            showModalBottomSheet(
              backgroundColor: Colors.transparent,
              context: context,
              isScrollControlled: true, // Important
              builder: (context) {
                return FilterBottomSheet();
              },
            );
          },
          child: Container(
            padding: Utils.all(value: 12.0),
            decoration: BoxDecoration(color: textColor, shape: BoxShape.circle),
            child: CustomImage(path: KImages.filter),
          ),
        ),
      ],
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Important for DraggableScrollableSheet
      backgroundColor: Colors.transparent,
      builder: (context) => FilterBottomSheet(),
    );
  }
}
