import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/routes/route_names.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';
import '../../../../../widgets/custom_text.dart';
import '../../../../home/presentation/screen/widget/popular_product_section.dart';

class ShopContainerWidget extends StatelessWidget {
  const ShopContainerWidget({super.key, required this.item});

  final PopularProduct item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, RouteNames.detailsScreen);
      },
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.0)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(6.0),
                  child: CustomImage(
                    path: item.img,
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  right: 5,
                  top: 5,
                  child: Container(
                    padding: Utils.all(value: 4.0),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: whiteColor,
                    ),
                    child: Icon(Icons.favorite_border, size: 20),
                  ),
                ),
                Positioned(
                  left: 5,
                  top: 5,
                  child: Container(
                    padding: Utils.symmetric(h: 6.0, v: 1.0),
                    decoration: BoxDecoration(
                      color: redColor,
                      borderRadius: BorderRadius.circular(50.0),
                    ),
                    child: CustomText(
                      text: item.persan,
                      fontSize: 12,
                      color: whiteColor,
                    ),
                  ),
                ),
              ],
            ),
            Utils.verticalSpace(10.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  text: item.categoryName,
                  fontSize: 10,
                  color: c323B49,
                ),
                Row(
                  children: [
                    Icon(Icons.star, color: cEAB308, size: 16),
                    CustomText(
                      text: '${item.rating} (${item.ratingCount})',
                      fontSize: 10,
                      color: c323B49,
                    ),
                  ],
                ),
              ],
            ),
            Utils.verticalSpace(6.0),
            CustomText(
              text: item.title,
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: textColor,
              maxLine: 1,
            ),
            Utils.verticalSpace(6.0),
            Row(
              children: [
                CustomText(
                  text: item.price,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
                Utils.horizontalSpace(8.0),
                CustomText(
                  text: '\$${item.offerPrice}',
                  fontSize: 11,
                  decoration: TextDecoration.lineThrough,
                  color: c323B49,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
