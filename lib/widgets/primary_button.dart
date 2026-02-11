import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/constraints.dart';
import '../utils/utils.dart';
import 'custom_text.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    Key? key,
    this.maximumSize = const Size(double.infinity, 50),
    required this.text,
    this.fontSize = 16.0,
    required this.onPressed,
    this.textColor = whiteColor,
    this.bgColor = primaryColor,
    this.minimumSize = const Size(double.infinity, 50),
    this.borderRadiusSize = 10.0,
  }) : super(key: key);

  final VoidCallback? onPressed;
  final String text;
  final Size maximumSize;
  final Size minimumSize;
  final double fontSize;
  final double borderRadiusSize;
  final Color textColor;
  final Color bgColor;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(borderRadiusSize);
    return ElevatedButton(
      onPressed: onPressed,
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(bgColor),
        splashFactory: NoSplash.splashFactory,
        shadowColor: WidgetStateProperty.all(transparent),
        overlayColor: WidgetStateProperty.all(transparent),
        elevation: WidgetStateProperty.all(0.0),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: borderRadius),
        ),
        minimumSize: WidgetStateProperty.all(minimumSize),
        maximumSize: WidgetStateProperty.all(maximumSize),
      ),
      child: Padding(
        padding: Utils.only(bottom: 4.0),
        child: Center(
          child: CustomText(
            text: text,
            color: textColor,
            fontSize: fontSize.sp,
            height: 1.5.h,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
