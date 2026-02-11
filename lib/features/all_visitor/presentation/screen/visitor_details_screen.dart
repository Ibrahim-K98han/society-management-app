import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/utils/constraints.dart';
import 'package:hvisitor_society_flutter/utils/k_images.dart';
import 'package:hvisitor_society_flutter/widgets/custom_form.dart';
import 'package:hvisitor_society_flutter/widgets/custom_image.dart';
import 'package:hvisitor_society_flutter/widgets/custom_text.dart';
import 'package:hvisitor_society_flutter/widgets/primary_button.dart';

import '../../../../utils/utils.dart';
import '../../../../widgets/custom_app_bar.dart';
import 'widget/details_text_widget.dart';

class VisitorDetailsScreen extends StatefulWidget {
  const VisitorDetailsScreen({super.key});

  @override
  State<VisitorDetailsScreen> createState() => _VisitorDetailsScreenState();
}

class _VisitorDetailsScreenState extends State<VisitorDetailsScreen> {
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: primaryColor,
              onPrimary: whiteColor,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _dateController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  // Time Picker
  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: primaryColor,
              onPrimary: whiteColor,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        final hour = picked.hourOfPeriod;
        final minute = picked.minute.toString().padLeft(2, '0');
        final period = picked.period == DayPeriod.am ? 'AM' : 'PM';
        _timeController.text = "$hour:$minute $period";
      });
    }
  }

  @override
  void dispose() {
    _dateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(title: 'Visitor Details'),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF79C999), Color(0xFFECF5F4)],
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: Utils.symmetric(v: 10.0),
            child: Column(
              children: [
                Utils.verticalSpace(100.0),
                Container(
                  padding: Utils.symmetric(h: 16.0, v: 16.0),
                  decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: 'Visitor Information',
                        fontWeight: FontWeight.w500,
                      ),
                      Divider(color: cEEEFF2),
                      DetailsTextWidget(
                        text: 'Visit Type',
                        widget: Container(
                          padding: Utils.symmetric(h: 6.0, v: 2.0),
                          decoration: BoxDecoration(
                            color: cCBD5E0,
                            borderRadius: BorderRadius.circular(50.0),
                          ),
                          child: CustomText(text: 'One Time', fontSize: 12),
                        ),
                      ),
                      DetailsTextWidget(
                        text: 'Visit Date',
                        widget: CustomText(text: '15/01/2026', fontSize: 12),
                      ),
                      DetailsTextWidget(
                        text: 'Visit Time',
                        widget: CustomText(text: '2:16 PM', fontSize: 12),
                      ),
                      DetailsTextWidget(
                        text: 'Check in Time',
                        widget: CustomText(
                          text: '2:16 AM 15/01/2026',
                          fontSize: 12,
                        ),
                      ),
                      DetailsTextWidget(
                        text: 'Visit Status',
                        widget: Container(
                          padding: Utils.symmetric(h: 6.0, v: 2.0),
                          decoration: BoxDecoration(
                            color: primaryColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(50.0),
                          ),
                          child: CustomText(
                            text: 'Complete',
                            fontSize: 12,
                            color: primaryColor,
                          ),
                        ),
                      ),
                      DetailsTextWidget(
                        text: 'Resaon',
                        widget: CustomText(
                          text: 'Id tempor ut neque d',
                          fontSize: 12,
                        ),
                      ),
                      Utils.verticalSpace(30.0),
                      CustomText(
                        text: 'Visitor Information',
                        fontWeight: FontWeight.w500,
                      ),
                      Divider(color: cEEEFF2),
                      DetailsTextWidget(
                        text: 'QR ID',
                        widget: CustomText(text: '1950666544', fontSize: 12),
                      ),
                      DetailsTextWidget(
                        text: 'Visitor Name',
                        widget: CustomText(text: 'Cody Fisher', fontSize: 12),
                      ),
                      DetailsTextWidget(
                        text: 'Visit Purpose',
                        widget: CustomText(text: 'Personal', fontSize: 12),
                      ),
                      DetailsTextWidget(
                        text: 'Gender',
                        widget: CustomText(text: 'Man', fontSize: 12),
                      ),
                      DetailsTextWidget(
                        text: 'Number of Visitor',
                        widget: CustomText(text: '3', fontSize: 12),
                      ),
                      DetailsTextWidget(
                        text: 'Phone Number',
                        widget: CustomText(text: '01408315466', fontSize: 12),
                      ),
                      Utils.verticalSpace(30.0),
                      CustomText(
                        text: 'Vehicle Information',
                        fontWeight: FontWeight.w500,
                      ),
                      Divider(color: cEEEFF2),
                      DetailsTextWidget(
                        text: 'Vehicle Type',
                        widget: CustomText(text: 'Car', fontSize: 12),
                      ),
                      DetailsTextWidget(
                        text: 'Vehicle Number',
                        widget: CustomText(text: 'HA -41-654', fontSize: 12),
                      ),
                      DetailsTextWidget(
                        text: 'Vehicle',
                        widget: CustomText(text: 'Personal', fontSize: 12),
                      ),
                      Utils.verticalSpace(30.0),
                      CustomText(
                        text: 'Document File',
                        fontWeight: FontWeight.w500,
                      ),
                      Divider(color: cEEEFF2),
                      Utils.verticalSpace(10.0),
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6.0),
                          child: CustomImage(
                            path: KImages.nid,
                            width: 200.0,
                            height: 135.0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Utils.verticalSpace(20.0),
                PrimaryButton(
                  borderRadiusSize: 50.0,
                  text: 'Regenerate Now',
                  onPressed: () {
                    _showRegenerateDialog(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showRegenerateDialog(BuildContext context) {
    _dateController.clear();
    _timeController.clear();

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.0,
            vertical: 16.0,
          ),
          insetPadding: EdgeInsets.symmetric(horizontal: 16.0),
          actionsPadding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          backgroundColor: whiteColor,
          title: Container(
            padding: Utils.symmetric(h: 12.0, v: 4.0),
            decoration: BoxDecoration(
              color: primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6.0),
            ),
            child: CustomText(
              text: 'Regenerate QR Code',
              fontWeight: FontWeight.w500,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomForm(
                label: 'Visit Date',
                child: TextFormField(
                  controller: _dateController,
                  readOnly: true,
                  decoration: InputDecoration(
                    hintText: 'Select date',
                    suffixIcon: GestureDetector(
                      onTap: () => _selectDate(context),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: CustomImage(path: KImages.calendar),
                      ),
                    ),
                  ),
                  onTap: () => _selectDate(context),
                ),
              ),
              Utils.verticalSpace(10.0),
              CustomForm(
                label: 'Visit Time',
                child: TextFormField(
                  controller: _timeController,
                  readOnly: true,
                  decoration: InputDecoration(
                    hintText: 'Select time',
                    suffixIcon: GestureDetector(
                      onTap: () => _selectTime(context),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: CustomImage(path: KImages.time),
                      ),
                    ),
                  ),
                  onTap: () => _selectTime(context),
                ),
              ),
              Utils.verticalSpace(20.0),
              PrimaryButton(
                borderRadiusSize: 50.0,
                text: 'Regenerate Save',
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
