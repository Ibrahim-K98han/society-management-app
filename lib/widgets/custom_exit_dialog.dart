import 'package:flutter/material.dart';
import '../utils/constraints.dart';
import '../utils/k_images.dart';
import '../utils/utils.dart';
import 'custom_image.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog({
    super.key,
    required this.icon,
    required this.child,
    this.height = 0.0,
  });

  final String icon;
  final Widget child;
  final double height;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Dialog(
      insetPadding: Utils.symmetric(),
      shape: RoundedRectangleBorder(borderRadius: Utils.borderRadius()),
      child: SizedBox(
        width: Utils.hSize(size.width),
        height: Utils.vSize(height),
        child: Column(
          children: [
            Utils.verticalSpace(12.0),
            Center(
              child: CustomImage(
                width: 60,
                fit: BoxFit.cover,
                path: KImages.exitFromAppIcon,
                color: redColor,
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }
}
