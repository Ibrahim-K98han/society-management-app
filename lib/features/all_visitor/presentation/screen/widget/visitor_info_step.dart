import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/utils/constraints.dart';
import 'package:hvisitor_society_flutter/utils/k_images.dart';
import 'package:hvisitor_society_flutter/utils/utils.dart';
import 'package:hvisitor_society_flutter/widgets/custom_form.dart';
import 'package:hvisitor_society_flutter/widgets/custom_image.dart';
import 'package:hvisitor_society_flutter/widgets/custom_text.dart';

class VisitorInfoStep extends StatefulWidget {
  const VisitorInfoStep({super.key});

  @override
  State<VisitorInfoStep> createState() => _VisitorInfoStepState();
}

class _VisitorInfoStepState extends State<VisitorInfoStep> {
  String? selectedValue;
  String? selectedVisitor;
  List<String> items = ['Male', 'Female', 'Other'];
  List<String> visitor = ['1', '2', '3'];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Utils.verticalSpace(20.0),
        CustomText(text: 'Upload Photos', fontSize: 12),
        Utils.verticalSpace(6.0),
        DottedBorder(
          options: RoundedRectDottedBorderOptions(
            radius: Radius.circular(100.0),
            color: c323B49,
            strokeWidth: 1,
            dashPattern: [4, 5],
          ),
          child: Container(
            width: 110,
            height: 110,
            decoration: BoxDecoration(color: cEDF7F3, shape: BoxShape.circle),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomImage(path: KImages.camera),
                Utils.verticalSpace(6.0),
                CustomText(text: 'Upload Photo', fontSize: 12, color: c323B49),
              ],
            ),
          ),
        ),
        Utils.verticalSpace(14.0),
        CustomForm(
          label: 'Name',
          child: TextFormField(
            decoration: InputDecoration(hintText: 'Name here'),
          ),
        ),
        Utils.verticalSpace(14.0),
        CustomForm(
          label: 'Phone Number',
          child: TextFormField(
            decoration: InputDecoration(hintText: 'Number here'),
          ),
        ),
        Utils.verticalSpace(14.0),
        CustomText(text: 'Gender', fontWeight: FontWeight.w500),
        Utils.verticalSpace(6.0),
        DropdownButtonFormField<String>(
          focusColor: Colors.white,
          value: selectedValue,
          hint: CustomText(text: 'Select Gender', color: cA0AEC0),
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 2),
            // vertical padding বাড়ান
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
          label: 'Relation',
          child: TextFormField(
            decoration: InputDecoration(hintText: 'Type here'),
          ),
        ),
        Utils.verticalSpace(14.0),
        CustomText(text: 'Number of Visitors', fontWeight: FontWeight.w500),
        Utils.verticalSpace(6.0),
        DropdownButtonFormField<String>(
          dropdownColor: whiteColor,
          focusColor: Colors.white,
          value: selectedVisitor,
          hint: CustomText(text: 'Select Visitors Number', color: cA0AEC0),
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 2),
            isDense: false,
          ),
          items: visitor.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: CustomText(text: item),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              selectedVisitor = newValue;
            });
          },
        ),

        Utils.verticalSpace(14.0),
        CustomForm(
          label: 'Member Name',
          child: TextFormField(
            decoration: InputDecoration(hintText: 'Name here'),
          ),
        ),
        Utils.verticalSpace(14.0),
        CustomText(text: 'Document Upload', fontWeight: FontWeight.w500),
        Utils.verticalSpace(6.0),
        Container(
          height: 50.0,
          padding: Utils.symmetric(h: 2.0, v: 2.0),
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(50.0),
          ),
          child: Row(
            children: [
              Container(
                height: 48.0,
                width: 110,
                decoration: BoxDecoration(
                  color: cEEEFF2,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(50.0),
                    topLeft: Radius.circular(50.0),
                  ),
                ),
                child: Center(child: CustomText(text: 'Choose File')),
              ),
              Utils.horizontalSpace(16.0),
              CustomText(text: 'No File Chosen', color: cA0AEC0),
            ],
          ),
        ),
        Utils.verticalSpace(14.0),
      ],
    );
  }


}
