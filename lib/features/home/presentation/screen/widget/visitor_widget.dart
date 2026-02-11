import 'package:flutter/material.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';
import '../../../../../widgets/custom_text.dart';

class VisitorWidget extends StatelessWidget {
  const VisitorWidget({super.key, required this.icon, required this.label});

  final String icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Utils.only(right: 20.0),
      child: Column(
        crossAxisAlignment: .center,
        mainAxisAlignment: .center,
        children: [
          Container(
            decoration: BoxDecoration(
              color: whiteColor,
              shape: BoxShape.circle,
            ),
            child: CustomImage(path: icon, width: 50.0, height: 50.0),
          ),
          Utils.verticalSpace(4.0),
          CustomText(text: label, fontSize: 10, fontWeight: FontWeight.w500),
        ],
      ),
    );
  }
}
