import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/widgets/primary_button.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';
import '../../../../../widgets/custom_text.dart';

class PaymentPanicBtn extends StatelessWidget {
  final List<String> options = [
    "Security Threat",
    "Medical Emergency",
    "Fire Emergency",
    "Domestic Emergency",
    "Lift / Power Failure",
    "Accident / Injury",
    "Others Option",
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Utils.symmetric(),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: Utils.symmetric(h: 30.0, v: 12.0),
              decoration: BoxDecoration(
                color: textColor,
                borderRadius: BorderRadius.circular(50.0),
              ),
              child: Row(
                children: [
                  CustomImage(path: KImages.payment, width: 24.0, height: 24.0),
                  Utils.horizontalSpace(10.0),
                  CustomText(text: 'Payment', color: whiteColor),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              showModalBottomSheet(
                backgroundColor: whiteColor,
                context: context,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                builder: (context) {
                  return TweenAnimationBuilder(
                    tween: Tween(begin: const Offset(0, 1), end: Offset.zero),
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
                              text: 'Panic Alert Type',
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                            Padding(
                              padding: Utils.symmetric(v: 10.0),
                              child: Divider(color: cEEEFF2),
                            ),

                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: options.map((text) {
                                final bool isSelected =
                                    text == "Medical Emergency";
                                return Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? const Color(0xFF0F172A)
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                  child: CustomText(
                                    text: text,
                                    color: isSelected
                                        ? Colors.white
                                        : textColor,
                                  ),
                                );
                              }).toList(),
                            ),
                            Utils.verticalSpace(20.0),
                            Row(

                              children: [
                                Expanded(
                                  child: PrimaryButton(
                                    minimumSize: Size(100, 50),
                                    borderRadiusSize: 50.0,
                                    bgColor: cFFE5E5,
                                    textColor: redColor,
                                    text: 'Cancel',
                                    onPressed: () {},
                                  ),
                                ),
                                Utils.horizontalSpace(20.0),
                                Expanded(
                                  child: PrimaryButton(
                                    minimumSize: Size(100, 50),
                                    borderRadiusSize: 50.0,
                                    text: 'Send Now',
                                    onPressed: () {},
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
            child: Container(
              padding: Utils.symmetric(h: 18.0, v: 12.0),
              decoration: BoxDecoration(
                color: Color(0xffDD3333),
                borderRadius: BorderRadius.circular(50.0),
              ),
              child: Row(
                children: [
                  CustomImage(path: KImages.alert, width: 24.0, height: 24.0),
                  Utils.horizontalSpace(10.0),
                  CustomText(
                    text: 'Panic Alert',
                    color: whiteColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
