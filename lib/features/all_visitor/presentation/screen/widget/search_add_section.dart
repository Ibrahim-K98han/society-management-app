import 'package:flutter/material.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';

class SearchAddSection extends StatelessWidget {
  const SearchAddSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Utils.verticalSpace(100.0),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: TextFormField(
                decoration: InputDecoration(
                  hintText: 'Search Visitor...',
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
            Container(
              padding: Utils.all(value: 12.0),
              decoration: BoxDecoration(
                color: textColor,
                shape: BoxShape.circle,
              ),
              child: CustomImage(path: KImages.add)
            ),
          ],
        ),
      ],
    );
  }
}
