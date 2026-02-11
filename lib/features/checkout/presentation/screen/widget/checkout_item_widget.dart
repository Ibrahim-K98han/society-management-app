import 'package:flutter/material.dart';
import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';
import '../../../../../widgets/custom_text.dart';

class CheckoutItemWidget extends StatefulWidget {
  const CheckoutItemWidget({super.key});

  @override
  State<CheckoutItemWidget> createState() => _CheckoutItemWidgetState();
}

class _CheckoutItemWidgetState extends State<CheckoutItemWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Row(
        crossAxisAlignment: .center,
        children: [
          Container(
            decoration: BoxDecoration(color: cEEEFF2),
            child: Padding(
              padding: const EdgeInsets.all(1.0),
              child: CustomImage(path: KImages.p2, width: 76, height: 76),
            ),
          ),
          Utils.horizontalSpace(6.0),
          Column(
            crossAxisAlignment: .start,
            children: [
              CustomText(
                text: 'Custom Gold Woman Bag',
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              Utils.verticalSpace(8.0),
              Row(
                children: [
                  Row(
                    children: [
                      CustomText(text: 'Color: ', fontSize: 10, color: c718096),
                      CustomText(text: 'Black', fontSize: 10),
                    ],
                  ),
                  Padding(
                    padding: Utils.symmetric(h: 10.0),
                    child: Container(
                      width: 6.0,
                      height: 6.0,
                      decoration: BoxDecoration(
                        color: c718096,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      CustomText(text: 'Size: ', fontSize: 10, color: c718096),
                      CustomText(text: 'M', fontSize: 10),
                    ],
                  ),
                ],
              ),
              Utils.verticalSpace(22.0),
              Row(
                mainAxisSize: .min,
                children: [
                  CustomText(
                    text: '\$${79.99}',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  Padding(
                    padding: Utils.symmetric(h: 10.0),
                    child: Container(
                      width: 6.0,
                      height: 6.0,
                      decoration: BoxDecoration(
                        color: c718096,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  CustomText(
                    text: 'Qty: 1',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
