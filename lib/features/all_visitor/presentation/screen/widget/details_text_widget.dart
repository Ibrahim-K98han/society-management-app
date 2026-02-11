import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/utils/constraints.dart';
import 'package:hvisitor_society_flutter/utils/utils.dart';
import 'package:hvisitor_society_flutter/widgets/custom_text.dart';

class DetailsTextWidget extends StatelessWidget {
  const DetailsTextWidget({
    super.key,
    required this.text,
    required this.widget,
  });

  final String text;
  final Widget widget;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Utils.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          CustomText(text: '$text:', fontSize: 12, color: c718096),
          widget,
        ],
      ),
    );
  }
}
