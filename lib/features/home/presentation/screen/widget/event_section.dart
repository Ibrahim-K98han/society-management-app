import 'package:flutter/material.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';
import '../../../../../widgets/custom_text.dart';
import '../../../../../widgets/heading_text_widget.dart';

class EventSection extends StatelessWidget {
  const EventSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: Utils.symmetric(),
          child: HeadingTextWidget(
            heading: 'Recent Event',
            subHeading: 'View All',
            onTap: () {

            },
          ),
        ),
        Utils.verticalSpace(8.0),
        ListView.builder(
          padding: Utils.symmetric(v: 10.0),
          shrinkWrap: true,
          primary: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: 3,
          itemBuilder: (context, index) {
            return Padding(
              padding: Utils.only(bottom: 16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: whiteColor,
                  borderRadius: BorderRadius.circular(6.0),
                ),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(6.0),
                            topRight: Radius.circular(6.0),
                          ),
                          child: CustomImage(
                            path: KImages.event,
                            height: 176,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          top: 10,
                          left: 10,
                          child: Container(
                            padding: Utils.symmetric(h: 10.0, v: 5.0),
                            decoration: BoxDecoration(
                              color: primaryColor,
                              borderRadius: BorderRadius.circular(50.0),
                            ),
                            child: CustomText(
                              text: 'Available',
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: whiteColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Utils.verticalSpace(10.0),
                    Padding(
                      padding: Utils.symmetric(h: 16.0, v: 10.0),
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Row(
                            children: [
                              Row(
                                mainAxisSize: .min,
                                children: [
                                  CustomImage(
                                    path: KImages.calendar,
                                    width: 16,
                                    height: 16,
                                  ),
                                  Utils.horizontalSpace(4.0),
                                  CustomText(
                                    text: 'Friday, Aug 9, 2025',
                                    fontSize: 12,
                                    color: c323B49,
                                  ),
                                ],
                              ),
                              Padding(
                                padding: Utils.symmetric(h: 8.0),
                                child: Container(
                                  width: 1,
                                  height: 10,
                                  decoration: BoxDecoration(color: cCBD5E0),
                                ),
                              ),
                              Row(
                                mainAxisSize: .min,
                                children: [
                                  CustomImage(
                                    path: KImages.time,
                                    width: 16,
                                    height: 16,
                                  ),
                                  Utils.horizontalSpace(4.0),
                                  CustomText(
                                    text: 'Friday, Aug 9, 2025',
                                    fontSize: 12,
                                    color: c323B49,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Utils.verticalSpace(10.0),
                          CustomText(
                            text: 'Couple Dancing in There Wedding',
                            fontSize: 16,
                            maxLine: 1,
                            fontWeight: FontWeight.w500,
                          ),
                          Padding(
                            padding: Utils.symmetric(h: 0.0, v: 10.0),
                            child: Divider(color: cF1F2F4),
                          ),
                          Row(
                            mainAxisAlignment: .spaceBetween,
                            children: [
                              Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(50.0),
                                    child: CustomImage(
                                      path: KImages.profileImg,
                                      width: 20,
                                      height: 20,
                                    ),
                                  ),
                                  Utils.horizontalSpace(4.0),
                                  Row(
                                    children: [
                                      CustomText(text: 'by', fontSize: 12),
                                      CustomText(
                                        text: ' Cody Lee',
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  CustomImage(
                                    path: KImages.location,
                                    width: 16,
                                    height: 16,
                                  ),
                                  Utils.horizontalSpace(4.0),
                                  CustomText(
                                    text: 'Clubhouse Auditorium',
                                    fontSize: 12,
                                    color: c323B49,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
