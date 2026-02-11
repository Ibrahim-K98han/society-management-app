import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';
import '../../../../../widgets/custom_text.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: Size.fromHeight(114),
      child: Container(
        padding: Utils.only(left: 20.0, bottom: 25.0, top: 60.0, right: 20.0),
        decoration: BoxDecoration(
          color: primaryColor,
          borderRadius: BorderRadius.only(
            bottomRight: Radius.circular(10.0),
            bottomLeft: Radius.circular(10.0),
          ),
        ),
        child: Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(50.0),
                  child: CustomImage(
                    path: KImages.profileImg,
                    width: 40.0,
                    height: 40.0,
                  ),
                ),
                Utils.horizontalSpace(10.0),
                CustomText(
                  text: 'Michael AH',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: whiteColor,
                ),
              ],
            ),
            Row(
              children: [
                Container(
                  padding: Utils.all(value: 10.0),
                  decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.circular(50.0),
                  ),
                  child: CustomImage(path: KImages.search),
                ),
                Utils.horizontalSpace(12.0),
                Container(
                  padding: Utils.all(value: 8.0),
                  decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.circular(50.0),
                  ),
                  child: badges.Badge(
                    position: badges.BadgePosition.topEnd(),
                    badgeContent: CustomText(
                      text: '3',
                      fontSize: 12,
                      color: whiteColor,
                    ),
                    child: CustomImage(
                      path: KImages.notification,
                      width: 20,
                      height: 20,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(110);
}
