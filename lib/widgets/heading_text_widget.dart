import 'package:flutter/material.dart';

import '../utils/constraints.dart';
import 'custom_text.dart';

class HeadingTextWidget extends StatelessWidget {
  const HeadingTextWidget({
    super.key,
    required this.heading,
    required this.subHeading,
    required this.onTap,
  });

  final String heading;
  final String subHeading;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        CustomText(text: heading, fontSize: 16, fontWeight: FontWeight.w500),
        GestureDetector(
          onTap: onTap,
          child: CustomText(text: subHeading, color: primaryColor),
        ),
      ],
    );
  }
}
