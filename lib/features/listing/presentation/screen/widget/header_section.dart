import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';
import '../../../../../widgets/custom_text.dart';

class HeaderSection extends StatefulWidget {
  const HeaderSection({super.key});

  @override
  State<HeaderSection> createState() => _HeaderSectionState();
}

class _HeaderSectionState extends State<HeaderSection> {
  String? selectedSize;
  Color? selectedColor;
  final List<Color> colors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.yellow,
    Colors.orange,
  ];
  final List<String> size = ["S", "M", "L", "XL", "XXL"];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Utils.symmetric(v: 10.0),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Row(
                children: [
                  CustomImage(path: KImages.handBag),
                  Utils.horizontalSpace(4.0),
                  CustomText(text: 'Hand Bag', fontSize: 12, color: c323B49),
                ],
              ),
              Row(
                children: [
                  CustomImage(path: KImages.brand),
                  Utils.horizontalSpace(4.0),
                  Row(
                    children: [
                      CustomText(text: 'Brand: ', fontSize: 12, color: c718096),
                      CustomText(text: 'Infinity', fontSize: 12),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Utils.verticalSpace(8.0),
          CustomText(
            text: 'Custom Gold Woman Bag',
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          Utils.verticalSpace(8.0),
          Row(
            children: [
              Icon(Icons.star, color: cEAB308, size: 16),
              Utils.horizontalSpace(4.0),
              CustomText(text: '4.8(379)', fontSize: 12),
            ],
          ),
          Utils.verticalSpace(8.0),
          Row(
            children: [
              CustomText(
                text: '\$${79.99}',
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              Utils.horizontalSpace(4.0),
              CustomText(
                decoration: TextDecoration.lineThrough,
                text: '\$${98.99}',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: cA0A0A0,
              ),
              Utils.horizontalSpace(12.0),
              Container(
                padding: Utils.symmetric(h: 10.0, v: 4.0),
                decoration: BoxDecoration(
                  color: whiteColor,
                  borderRadius: BorderRadius.circular(50.0),
                ),
                child: CustomText(
                  text: '300+ Stock',
                  color: primaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Utils.verticalSpace(16.0),
          Row(
            children: [
              CustomText(text: 'Color', fontSize: 12),
              Utils.horizontalSpace(8.0),
              Wrap(
                spacing: 4,
                runSpacing: 8,
                children: colors.map((color) {
                  final bool isSelected = selectedColor == color;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedColor = isSelected ? null : color;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(2), // outer ring space
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? textColor
                              : Colors.transparent, // outer ring
                          width: 1,
                        ),
                      ),
                      child: Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected
                                ? Colors.white
                                : Colors.transparent, // inner ring
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
          Utils.verticalSpace(16.0),
          Row(
            children: [
              CustomText(text: 'Size', fontSize: 12),
              Utils.horizontalSpace(8.0),
              Wrap(
                spacing: 4,
                runSpacing: 8,
                children: size.map((text) {
                  final bool isSelected = selectedSize == text;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedSize = isSelected ? null : text;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? primaryColor : Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: CustomText(
                        text: text,
                        fontSize: 12,
                        color: isSelected ? Colors.white : textColor,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
          Utils.verticalSpace(16.0),
          CustomText(text: 'Overview', fontSize: 16, fontWeight: FontWeight.w500),
          ReadMoreText(
            "Flutter is an open-source UI software development toolkit created by Google. "
            "It is used to develop applications for Android, iOS, Linux, macOS, Windows, "
            "Google Fuchsia, and the web from a single codebase.",
            trimLines: 3,
            trimMode: TrimMode.Line,
            trimCollapsedText: ' Read more+',
            trimExpandedText: ' Read less',
            moreStyle: TextStyle(
              color: primaryColor,
              fontWeight: FontWeight.bold,
            ),
            lessStyle: TextStyle(
              color: primaryColor,
              fontWeight: FontWeight.bold,
            ),
            style: TextStyle(fontSize: 12),
          ),
          Utils.verticalSpace(16.0),
          Container(
            padding: Utils.symmetric(h: 16.0, v: 10.0),
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(6.0),
            ),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 20),
                    Row(
                      children: [
                        CustomText(
                          text: '4.9',
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                        CustomText(
                          text: '(134) Rating',
                          fontSize: 16,
                          color: grayColor,
                        ),
                      ],
                    ),
                  ],
                ),
                CustomText(
                  text: 'View All',
                  decoration: TextDecoration.underline,
                ),
              ],
            ),
          ),
          Utils.verticalSpace(8.0),
        ],
      ),
    );
  }
}
