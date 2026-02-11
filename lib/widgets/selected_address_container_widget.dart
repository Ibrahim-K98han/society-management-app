import 'package:flutter/material.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';
import '../../../../../widgets/custom_text.dart';
import '../routes/route_names.dart';

class SelectedAddressContainerWidget extends StatelessWidget {
  const SelectedAddressContainerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Utils.symmetric(h: 12.0, v: 10.0),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: ListTile(
        minVerticalPadding: 0.0,
        horizontalTitleGap: 10.0,
        minTileHeight: 0.0,
        minLeadingWidth: 0.0,
        titleAlignment: ListTileTitleAlignment.top,
        contentPadding: EdgeInsets.zero,
        leading: Container(
          padding: Utils.all(value: 8.0),
          decoration: BoxDecoration(color: cF1F2F4, shape: BoxShape.circle),
          child: CustomImage(path: KImages.location, color: redColor),
        ),
        title: Column(
          crossAxisAlignment: .start,
          children: [
            CustomText(
              text: 'Jonson Roy #0154',
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
            Utils.verticalSpace(6.0),
            CustomText(text: '+880 16890 91933', fontSize: 12),
            Utils.verticalSpace(6.0),
            CustomText(
              text: 'House-8, Road-7, Block-A, Dhaka-1216',
              fontSize: 12,
            ),
          ],
        ),
        trailing: GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, RouteNames.addAddressScreen);
          },
          child: Container(
            padding: Utils.symmetric(h: 8.0, v: 4.0),
            decoration: BoxDecoration(
              border: Border.all(color: cCBD5E0),
              borderRadius: BorderRadius.circular(4.0),
            ),
            child: Row(
              mainAxisSize: .min,
              children: [
                CustomImage(
                  path: KImages.edit,
                  color: primaryColor,
                  width: 14,
                  height: 14,
                ),
                Utils.horizontalSpace(4.0),
                CustomText(text: 'Edit', fontSize: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
