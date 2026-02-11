import 'package:flutter/material.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';
import '../../../../../widgets/custom_text.dart';

class HomeTopHorizontalWidget extends StatelessWidget {
  const HomeTopHorizontalWidget({
    super.key,
    required this.icon,
    required this.label,
  });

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
            padding: Utils.all(value: 14.0),
            decoration: BoxDecoration(color: whiteColor, shape: BoxShape.circle),
            child: CustomImage(path: icon, width: 24.0, height: 24.0),
          ),
          Utils.verticalSpace(6.0),
          CustomText(text: label, fontSize: 10, fontWeight: FontWeight.w500),
        ],
      ),
    );
  }
}
