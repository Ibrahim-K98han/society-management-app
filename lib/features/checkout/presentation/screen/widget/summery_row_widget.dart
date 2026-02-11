import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/utils/constraints.dart';
import 'package:hvisitor_society_flutter/utils/utils.dart';
import 'package:hvisitor_society_flutter/widgets/custom_text.dart';

class SummeryRowWidget extends StatelessWidget {
  const SummeryRowWidget({
    super.key,
    required this.title,
    required this.value,
    this.titleColor = c323B49,
    this.valueColor = textColor,
    this.titleFontWeight = FontWeight.w400,
    this.valueFontWeight = FontWeight.w500,
    this.titleFontSize = 12,
    this.valueFontSize = 12,
  });

  final String title;
  final String value;
  final Color titleColor;
  final Color valueColor;
  final FontWeight titleFontWeight;
  final FontWeight valueFontWeight;
  final double titleFontSize;
  final double valueFontSize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Utils.only(top: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomText(
            text: title,
            fontSize: titleFontSize,
            fontWeight: titleFontWeight,
            color: titleColor,
          ),
          CustomText(
            text: value,
            fontSize: valueFontSize,
            fontWeight: valueFontWeight,
            color: valueColor,
          ),
        ],
      ),
    );
  }
}
