import 'package:flutter/material.dart';

import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';

class BannerSection extends StatelessWidget {
  const BannerSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Utils.verticalSpace(20.0),
        Padding(
          padding: Utils.symmetric(),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(6.0),
            child: CustomImage(
              path: KImages.banner,
              width: double.infinity,
              height: 108,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }
}
