import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/routes/route_names.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_form.dart';
import '../../../../../widgets/custom_image.dart';
import '../../../../../widgets/custom_text.dart';
import '../../../../../widgets/primary_button.dart';

class VisitorContainerWidget extends StatefulWidget {
  const VisitorContainerWidget({super.key});

  @override
  State<VisitorContainerWidget> createState() => _VisitorContainerWidgetState();
}

class _VisitorContainerWidgetState extends State<VisitorContainerWidget> {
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
    return Padding(
      padding: Utils.only(bottom: 16.0),
      child: Container(
        padding: Utils.symmetric(h: 20.0, v: 8.0),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Column(
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              minVerticalPadding: 0.0,
              horizontalTitleGap: 10.0,
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(50.0),
                child: CustomImage(
                  path: KImages.profileImg,
                  width: 40,
                  height: 40,
                ),
              ),
              title: CustomText(
                text: 'Cody Fisher',
                fontWeight: FontWeight.w500,
              ),
              subtitle: Row(
                children: [
                  CustomText(text: 'Purpose: ', fontSize: 12, color: c718096),
                  CustomText(text: 'Guest Visit', fontSize: 12),
                ],
              ),
              trailing: Container(
                decoration: BoxDecoration(
                  color: cE0F0EB,
                  shape: BoxShape.circle,
                ),
                child: PopupMenuButton<int>(
                  padding: EdgeInsets.zero,
                  menuPadding: EdgeInsets.zero,
                  offset: const Offset(0, 50),
                  icon: const Icon(Icons.more_vert),
                  color: whiteColor,
                  onSelected: (value) {
                    if (value == 1) {
                      showModalBottomSheet(
                        backgroundColor: whiteColor,
                        context: context,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(30),
                          ),
                        ),
                        builder: (context) {
                          return TweenAnimationBuilder(
                            tween: Tween(
                              begin: const Offset(0, 1),
                              end: Offset.zero,
                            ),
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeOut,
                            builder: (context, Offset value, child) {
                              return FractionalTranslation(
                                translation: value,
                                child: child,
                              );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: whiteColor,
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(30),
                                ),
                              ),
                              padding: const EdgeInsets.all(16),
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CustomText(
                                      text: 'Share QR Code',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    Padding(
                                      padding: Utils.symmetric(v: 10.0),
                                      child: Divider(color: cEEEFF2),
                                    ),
                                    Utils.verticalSpace(30.0),
                                    CustomImage(
                                      path: KImages.qrCode,
                                      width: 84.0,
                                      height: 84.0,
                                    ),
                                    Utils.verticalSpace(20.0),
                                    CustomText(
                                      text: 'Share Visitor Pass',
                                      fontSize: 18,
                                    ),
                                    Utils.verticalSpace(16.0),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        GestureDetector(
                                          onTap: () {},

                                          child: CustomImage(
                                            path: KImages.gmail,
                                            width: 44.0,
                                            height: 44.0,
                                          ),
                                        ),
                                        Utils.horizontalSpace(16.0),
                                        GestureDetector(
                                          onTap: () {},
                                          child: CustomImage(
                                            path: KImages.whatsapp,
                                            width: 44.0,
                                            height: 44.0,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Utils.verticalSpace(16.0),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    } else if (value == 2) {
                      Navigator.pushNamed(
                        context,
                        RouteNames.visitorDetailsScreen,
                      );
                    } else if (value == 3) {
                      _showRegenerateDialog(context);
                    } else if (value == 4) {
                      Navigator.pushNamed(context, RouteNames.addVisitorScreen);
                    }
                  },
                  itemBuilder: (context) => <PopupMenuEntry<int>>[
                    PopupMenuItem(
                      value: 1,
                      child: Row(
                        children: [
                          CustomImage(
                            path: KImages.share,
                            width: 20.0,
                            height: 20.0,
                          ),
                          Utils.horizontalSpace(10.0),
                          CustomText(
                            text: "Share Now",
                            fontSize: 12,
                            color: c323B49,
                          ),
                        ],
                      ),
                    ),
                    const PopupMenuDivider(color: cF1F2F4, height: 0.0),
                    PopupMenuItem(
                      value: 2,
                      child: Row(
                        children: [
                          CustomImage(
                            path: KImages.viewDet,
                            width: 20.0,
                            height: 20.0,
                          ),
                          Utils.horizontalSpace(10.0),
                          CustomText(
                            text: "View Detail",
                            fontSize: 12,
                            color: c323B49,
                          ),
                        ],
                      ),
                    ),
                    const PopupMenuDivider(color: cF1F2F4, height: 0.0),
                    PopupMenuItem(
                      value: 3,
                      child: Row(
                        children: [
                          CustomImage(
                            path: KImages.refresh,
                            width: 20.0,
                            height: 20.0,
                          ),
                          Utils.horizontalSpace(10.0),
                          CustomText(
                            text: "Regenerate",
                            fontSize: 12,
                            color: c323B49,
                          ),
                        ],
                      ),
                    ),
                    const PopupMenuDivider(color: cF1F2F4, height: 0.0),
                    PopupMenuItem(
                      value: 4,
                      child: Row(
                        children: [
                          CustomImage(
                            path: KImages.edit,
                            width: 20.0,
                            height: 20.0,
                          ),
                          Utils.horizontalSpace(10.0),
                          CustomText(
                            text: "Edit",
                            fontSize: 12,
                            color: c323B49,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Divider(color: cEEEFF2),
            Utils.verticalSpace(6.0),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                CustomText(
                  text: '12 Jan, 10:00 AM',
                  fontSize: 12,
                  color: c718096,
                ),
                Container(
                  padding: Utils.symmetric(h: 12.0, v: 6.0),
                  decoration: BoxDecoration(
                    color: primaryColor.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(50.0),
                  ),
                  child: CustomText(
                    text: 'Approved',
                    fontSize: 12,
                    color: primaryColor,
                  ),
                ),
              ],
            ),
            Utils.verticalSpace(4.0),
          ],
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
