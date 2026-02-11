import 'package:flutter/material.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';
import '../../../../../widgets/custom_text.dart';

class CartContainerWidget extends StatefulWidget {
  const CartContainerWidget({super.key});

  @override
  State<CartContainerWidget> createState() => _CartContainerWidgetState();
}

class _CartContainerWidgetState extends State<CartContainerWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Utils.only(bottom: 10.0, left: 20.0, right: 20.0),
      child: Container(
        padding: Utils.symmetric(h: 0.0, v: 14.0),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Row(
          crossAxisAlignment: .center,
          children: [
            Checkbox(
              activeColor: primaryColor,
              side: BorderSide(color: primaryColor, width: 1),
              value: false,
              onChanged: (value) {},
              materialTapTargetSize:
              MaterialTapTargetSize.shrinkWrap,
            ),
            Container(
              decoration: BoxDecoration(color: cEEEFF2),
              child: Padding(
                padding: const EdgeInsets.all(1.0),
                child: CustomImage(
                  path: KImages.p3,
                  width: 76,
                  height: 76,
                ),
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
                        CustomText(
                          text: 'Color: ',
                          fontSize: 10,
                          color: c718096,
                        ),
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
                        CustomText(
                          text: 'Size: ',
                          fontSize: 10,
                          color: c718096,
                        ),
                        CustomText(text: 'M', fontSize: 10),
                      ],
                    ),
                  ],
                ),
                Utils.verticalSpace(10.0),
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Row(
                      mainAxisSize: .min,
                      children: [
                        CustomText(
                          text: '\$${79.99}',
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                        Utils.horizontalSpace(8.0),
                        CustomText(
                          decoration: TextDecoration.lineThrough,
                          text: '\$${98.99}',
                          fontSize: 11,
                          color: c718096,
                        ),
                      ],
                    ),
                    Utils.horizontalSpace(12.0),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: grayColor.withValues(alpha: 0.4),
                        ),
                        borderRadius: BorderRadius.circular(50.0),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Left Remove Button
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: grayColor.withValues(
                                alpha: 0.1,
                              ),
                              border: Border(
                                right: BorderSide(
                                  color: grayColor.withValues(
                                    alpha: 0.4,
                                  ),
                                ),
                              ),
                              borderRadius:
                              const BorderRadius.only(
                                topLeft: Radius.circular(
                                  50.0,
                                ),
                                bottomLeft: Radius.circular(
                                  50.0,
                                ),
                              ),
                            ),
                            child: Icon(
                              Icons.remove,
                              color: textColor,
                              size: 20,
                            ),
                          ),

                          // Number
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                            child: CustomText(
                              text: '1',
                              fontSize: 12,
                            ),
                          ),

                          // Right Add Button
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: grayColor.withValues(
                                alpha: 0.1,
                              ),
                              border: Border(
                                left: BorderSide(
                                  color: grayColor.withValues(
                                    alpha: 0.4,
                                  ),
                                ),
                              ),
                              borderRadius:
                              const BorderRadius.only(
                                topRight: Radius.circular(
                                  50.0,
                                ),
                                bottomRight: Radius.circular(
                                  50.0,
                                ),
                              ),
                            ),
                            child: Icon(
                              Icons.add,
                              color: textColor,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
