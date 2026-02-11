import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/utils/constraints.dart';
import 'package:hvisitor_society_flutter/utils/utils.dart';
import 'package:hvisitor_society_flutter/widgets/custom_form.dart';
import 'package:hvisitor_society_flutter/widgets/custom_text.dart';

class VisitInfoStep extends StatefulWidget {
  const VisitInfoStep({super.key});

  @override
  State<VisitInfoStep> createState() => _VisitInfoStepState();
}

class _VisitInfoStepState extends State<VisitInfoStep> {
  String? selectedValue;
  List<String> items = ['One Time', 'Recurring', 'Other'];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Utils.verticalSpace(20.0),
        CustomText(text: 'Visit Type', fontWeight: FontWeight.w500),
        Utils.verticalSpace(6.0),
        DropdownButtonFormField<String>(
          focusColor: Colors.white,
          value: selectedValue,
          hint: CustomText(text: 'Select Visit', color: cA0AEC0),
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 2),

            isDense: false,
          ),
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: CustomText(text: item),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              selectedValue = newValue;
            });
          },
        ),
        Utils.verticalSpace(14.0),
        CustomForm(
          label: 'Visit Time',
          child: TextFormField(
            decoration: InputDecoration(hintText: '2:30 PM'),
          ),
        ),
        Utils.verticalSpace(14.0),
        CustomForm(
          label: 'Reason for Visit',
          child: TextFormField(
            decoration: InputDecoration(
              hintText: 'Reason here',
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: primaryColor),
                borderRadius: BorderRadius.circular(6.0),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: cEEEFF2),
                borderRadius: BorderRadius.circular(6.0),
              ),
            ),
            maxLines: 4,
          ),
        ),
        Utils.verticalSpace(14.0),
      ],
    );
  }
}
