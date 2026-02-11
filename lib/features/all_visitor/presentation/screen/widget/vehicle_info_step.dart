import 'package:flutter/material.dart';
import '../../../../../utils/utils.dart';
import 'package:hvisitor_society_flutter/utils/constraints.dart';
import 'package:hvisitor_society_flutter/widgets/custom_form.dart';
import 'package:hvisitor_society_flutter/widgets/custom_text.dart';

class VehicleInfoStep extends StatefulWidget {
  const VehicleInfoStep({super.key});

  @override
  State<VehicleInfoStep> createState() => _VehicleInfoStepState();
}

class _VehicleInfoStepState extends State<VehicleInfoStep> {
  String? selectedValue;
  List<String> items = ['Cycle', 'Car', 'Bike', 'Other'];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Utils.verticalSpace(20.0),
        CustomText(text: 'Vehicle Type', fontWeight: FontWeight.w500),
        Utils.verticalSpace(6.0),
        DropdownButtonFormField<String>(
          focusColor: Colors.white,
          value: selectedValue,
          hint: CustomText(text: 'Select Vehicle', color: cA0AEC0),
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
          label: 'Vehicle Number',
          child: TextFormField(
            decoration: InputDecoration(hintText: 'HA-41-654'),
          ),
        ),
        Utils.verticalSpace(14.0),
        CustomForm(
          label: 'Vehicle Name/Model',
          child: TextFormField(
            decoration: InputDecoration(hintText: 'BMW 0005'),
          ),
        ),
        Utils.verticalSpace(14.0),
      ],
    );
  }


}
