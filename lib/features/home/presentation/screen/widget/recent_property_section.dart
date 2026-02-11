import 'package:flutter/material.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';
import '../../../../../widgets/custom_text.dart';
import '../../../../../widgets/heading_text_widget.dart';

class RecentPropertySection extends StatelessWidget {
  const RecentPropertySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: Utils.symmetric(),
          child: HeadingTextWidget(
            heading: 'Recent Property\'s',
            subHeading: 'View All',
            onTap: () {},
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
                padding: Utils.all(value: 10.0),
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
                          borderRadius: BorderRadius.circular(6.0),
                          child: CustomImage(
                            path: KImages.r1,
                            height: 180,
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
                              text: 'For Sale',
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: whiteColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Utils.verticalSpace(10.0),
                    CustomText(
                      text: 'Sunset Villa Oceanview Estate',
                      fontSize: 16,
                      maxLine: 1,
                      fontWeight: FontWeight.w500,
                    ),
                    Utils.verticalSpace(10.0),
                    Row(
                      children: [
                        CustomImage(
                          path: KImages.location,
                          width: 16,
                          height: 16,
                        ),
                        Utils.horizontalSpace(6.0),
                        CustomText(
                          text: '775 Rolling Green Rd.',
                          fontSize: 12,
                          color: c323B49,
                        ),
                      ],
                    ),
                    Padding(
                      padding: Utils.symmetric(h: 0.0, v: 10.0),
                      child: Divider(color: cEEEFF2),
                    ),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Row(
                          children: [
                            Row(
                              children: [
                                CustomImage(
                                  path: KImages.bed,
                                  width: 16,
                                  height: 16,
                                ),
                                Utils.horizontalSpace(6.0),
                                CustomText(
                                  text: '4 Room',
                                  fontSize: 12,
                                  color: c323B49,
                                ),
                              ],
                            ),
                            Padding(
                              padding: Utils.symmetric(h: 10.0),
                              child: Container(
                                width: 5.0,
                                height: 5.0,
                                decoration: BoxDecoration(
                                  color: cCBD5E0,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                CustomImage(
                                  path: KImages.view,
                                  width: 16,
                                  height: 16,
                                ),
                                Utils.horizontalSpace(6.0),
                                CustomText(
                                  text: '5820 Sqft',
                                  fontSize: 12,
                                  color: c323B49,
                                ),
                              ],
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            CustomText(
                              text: '\$${3.5}K',
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                            CustomText(
                              text: '/Month',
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
            );
          },
        ),
      ],
    );
  }
}
