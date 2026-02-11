import 'package:flutter/material.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_text.dart';
import '../../../../../widgets/heading_text_widget.dart';

class NoticeBoardWidget extends StatelessWidget {
  const NoticeBoardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Utils.verticalSpace(20.0),
        Padding(
          padding: Utils.symmetric(),
          child: HeadingTextWidget(
            heading: 'Noticeboard',
            subHeading: 'View All',
            onTap: () {},
          ),
        ),
        Utils.verticalSpace(12.0),
        SizedBox(
          height: 140,
          child: ListView.builder(
            padding: Utils.symmetric(h: 20.0),
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: 4,
            itemBuilder: (context, index) {
              return Padding(
                padding: Utils.only(right: 14.0),
                child: Container(
                  height: 140,
                  width: 280,
                  decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.circular(6.0),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 5.0,
                        height: 140,
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(6.0),
                            bottomLeft: Radius.circular(6.0),
                          ),
                        ),
                        child: CustomText(text: ''),
                      ),
                      Expanded(
                        child: Padding(
                          padding: Utils.symmetric(h: 16.0, v: 10.0),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: .spaceBetween,
                                children: [
                                  CustomText(
                                    text: 'Happy new year celebration',
                                    fontWeight: FontWeight.w500,
                                  ),
                                  Container(
                                    padding: Utils.symmetric(h: 6.0, v: 2.0),
                                    decoration: BoxDecoration(
                                      color: redColor,
                                      borderRadius: BorderRadius.circular(50.0),
                                    ),
                                    child: CustomText(
                                      text: 'New',
                                      color: whiteColor,
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),
                              Utils.verticalSpace(8.0),
                              CustomText(
                                text:
                                    'Wishing you a Happy New Year filled with peace, success, and prosperity.Thank you for being part of our community.',

                                fontSize: 12,
                                textAlign: TextAlign.start,
                                color: Color(0xff718096),
                              ),

                              Padding(
                                padding: Utils.only(top: 10.0, bottom: 10.0),
                                child: Divider(color: Color(0xffEEEFF2)),
                              ),

                              Row(
                                mainAxisAlignment: .spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      CustomText(
                                        text: 'By: ',
                                        fontSize: 12,
                                        color: Color(0xff718096),
                                      ),
                                      CustomText(
                                        text: 'Society Owner',
                                        fontSize: 12,
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      CustomText(
                                        text: 'Time: ',
                                        fontSize: 12,
                                        color: Color(0xff718096),
                                      ),
                                      CustomText(text: '2:16 AM', fontSize: 12),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
