import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/features/home/presentation/screen/widget/visitor_widget.dart';
import 'package:hvisitor_society_flutter/routes/route_names.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';
import '../../../../../widgets/custom_text.dart';
import '../../../../../widgets/heading_text_widget.dart';

class RecentVisitorWidget extends StatelessWidget {
  const RecentVisitorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<VisitorData> visitorData = [
      VisitorData(icon: KImages.profileImg, label: 'Sarah Johnson'),
      VisitorData(icon: KImages.v1, label: 'Cody Fisher'),
      VisitorData(icon: KImages.v2, label: 'David Miller'),
      VisitorData(icon: KImages.v3, label: 'Sarah Johnson'),
    ];
    return Padding(
      padding: Utils.symmetric(),
      child: Column(
        children: [
          Utils.verticalSpace(20.0),
          HeadingTextWidget(
            heading: 'Recent Visitor',
            subHeading: 'View All',
            onTap: () {
              Navigator.pushNamed(context, RouteNames.allVisitorScreen);
            },
          ),
          Utils.verticalSpace(8.0),
          Container(
            padding: Utils.symmetric(h: 15.0, v: 14.0),
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Row(
              children: [
                Column(
                  mainAxisAlignment: .center,
                  crossAxisAlignment: .center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RouteNames.addVisitorScreen,
                        );
                      },
                      child: CustomImage(path: KImages.addVisitor),
                    ),
                    Utils.verticalSpace(8.0),
                    GestureDetector(
                      child: CustomText(text: 'Add Visitor', fontSize: 10),
                    ),
                  ],
                ),
                Utils.horizontalSpace(20.0),
                Expanded(
                  child: SizedBox(
                    height: 70.0,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      itemCount: visitorData.length,
                      itemBuilder: (context, index) {
                        final item = visitorData[index];
                        return VisitorWidget(
                          icon: item.icon,
                          label: item.label,
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          Utils.verticalSpace(20.0),
        ],
      ),
    );
  }
}

class VisitorData {
  final String icon;
  final String label;

  VisitorData({required this.icon, required this.label});
}
