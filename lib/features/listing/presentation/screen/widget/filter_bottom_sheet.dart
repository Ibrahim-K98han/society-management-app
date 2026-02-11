import 'package:flutter/material.dart';
import '../../../../../utils/constraints.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_text.dart';
import '../../../../../widgets/primary_button.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  int? _minPrice;
  int? _maxPrice;
  String? selectedBrand;
  String? selectedCategory;
  String? selectedSize;
  String? selectedRating;

  void _onPriceChanged(RangeValues values) {
    setState(() {
      _minPrice = values.start.toInt();
      _maxPrice = values.end.toInt();
    });
  }

  final List<String> options = [
    "Intel",
    "Nikon",
    "Reebok",
    "Nivea",
    "Virgin",
    "Toyota",
    "Cisco",
  ];
  final List<String> category = [
    "Electronics",
    "Baby Toys",
    "Sports & Outdoors",
    "Books & Media",
    "Beauty & Health",
  ];

  final List<String> size = ["S", "M", "L", "XL", "XXL"];
  final List<String> rating = ["1", "2", "3", "4", "5"];

  final List<Color> colors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.yellow,
    Colors.orange,
  ];
  Color? selectedColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.9, // Max 90% height
      ),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Important - content size অনুযায়ী
        children: [
          // Drag Handle
          Container(
            margin: EdgeInsets.only(top: 12, bottom: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Scrollable Content
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: CustomText(
                      text: 'Search Filter',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Divider(color: cEEEFF2),
                  Utils.verticalSpace(10.0),

                  // Brands Section
                  Padding(
                    padding: Utils.symmetric(h: 10.0, v: 0.0),
                    child: CustomText(
                      text: 'Brands',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Padding(
                    padding: Utils.symmetric(h: 10.0, v: 4.0),
                    child: Divider(color: cEEEFF2),
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: options.map((text) {
                      final bool isSelected = selectedBrand == text;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedBrand = isSelected ? null : text;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected ? primaryColor : Colors.white,
                            borderRadius: BorderRadius.circular(30),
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
                  Utils.verticalSpace(16.0),

                  Padding(
                    padding: Utils.symmetric(h: 10.0, v: 0.0),
                    child: CustomText(
                      text: 'Select Category',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Padding(
                    padding: Utils.symmetric(h: 10.0, v: 4.0),
                    child: Divider(color: cEEEFF2),
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: category.map((text) {
                      final bool isSelected = selectedCategory == text;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedCategory = isSelected ? null : text;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected ? primaryColor : Colors.white,
                            borderRadius: BorderRadius.circular(30),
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
                  Utils.verticalSpace(16.0),
                  Padding(
                    padding: Utils.symmetric(h: 10.0, v: 0.0),
                    child: CustomText(
                      text: 'Price Range',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Padding(
                    padding: Utils.symmetric(h: 10.0, v: 4.0),
                    child: Divider(color: cEEEFF2),
                  ),
                  Column(
                    children: [
                      RangeSlider(
                        padding: EdgeInsets.zero,
                        activeColor: primaryColor,
                        inactiveColor: primaryColor.withOpacity(0.2),
                        values: RangeValues(
                          (_minPrice ?? 0).toDouble(),
                          (_maxPrice ?? 6000).toDouble(),
                        ),
                        min: 0,
                        max: 6000,
                        divisions: 40,
                        labels: RangeLabels(
                          '\$${(_minPrice ?? 0)}',
                          '\$${(_maxPrice ?? 6000)}',
                        ),
                        onChanged: _onPriceChanged,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            text: '\$${(_minPrice ?? 0)}',
                            fontSize: 12,
                          ),
                          CustomText(
                            text: '\$${(_maxPrice ?? 6000)}',
                            fontSize: 12,
                          ),
                        ],
                      ),
                    ],
                  ),
                  Utils.verticalSpace(16.0),

                  Padding(
                    padding: Utils.symmetric(h: 10.0, v: 0.0),
                    child: CustomText(
                      text: 'Color',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Padding(
                    padding: Utils.symmetric(h: 10.0, v: 4.0),
                    child: Divider(color: cEEEFF2),
                  ),
                  Wrap(
                    spacing: 8,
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
                            width: 30,
                            height: 30,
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

                  Utils.verticalSpace(20.0),

                  Padding(
                    padding: Utils.symmetric(h: 10.0, v: 0.0),
                    child: CustomText(
                      text: 'Size',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Padding(
                    padding: Utils.symmetric(h: 10.0, v: 4.0),
                    child: Divider(color: cEEEFF2),
                  ),
                  Wrap(
                    spacing: 8,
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
                  Utils.verticalSpace(16.0),

                  Padding(
                    padding: Utils.symmetric(h: 10.0, v: 0.0),
                    child: CustomText(
                      text: 'Rating',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Padding(
                    padding: Utils.symmetric(h: 10.0, v: 4.0),
                    child: Divider(color: cEEEFF2),
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: rating.map((text) {
                      final bool isSelected = selectedRating == text;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedRating = isSelected ? null : text;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected ? primaryColor : Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CustomText(
                                text: text,
                                fontSize: 12,
                                color: isSelected ? Colors.white : textColor,
                              ),
                              Utils.horizontalSpace(4.0),
                              Icon(Icons.star, size: 16, color: Colors.amber),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  Utils.verticalSpace(30.0),
                  Row(
                    children: [
                      Expanded(
                        child: PrimaryButton(
                          minimumSize: Size(100, 50),
                          borderRadiusSize: 50.0,
                          bgColor: Colors.transparent,
                          textColor: redColor,
                          text: 'Clear Filter',
                          onPressed: () {
                            setState(() {
                              selectedBrand = null;
                              selectedCategory = null;
                              _minPrice = null;
                              _maxPrice = null;
                            });
                          },
                        ),
                      ),
                      Utils.horizontalSpace(20.0),
                      Expanded(
                        child: PrimaryButton(
                          minimumSize: Size(100, 50),
                          borderRadiusSize: 50.0,
                          text: 'Apply Now',
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                      ),
                    ],
                  ),
                  Utils.verticalSpace(20.0),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
