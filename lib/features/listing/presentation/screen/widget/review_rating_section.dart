import 'package:flutter/material.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';
import '../../../../../widgets/custom_text.dart';

class ReviewRatingSection extends StatefulWidget {
  const ReviewRatingSection({super.key});

  @override
  State<ReviewRatingSection> createState() => _ReviewRatingSectionState();
}

class _ReviewRatingSectionState extends State<ReviewRatingSection> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Utils.symmetric(v: 0.0),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            horizontalTitleGap: 8.0,
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(50.0),
              child: CustomImage(
                path: KImages.profileImg,
                width: 44.0,
                height: 44.0,
              ),
            ),
            title: Row(
              children: List.generate(
                5,
                (index) => Icon(Icons.star, color: cEAB308, size: 16),
              ),
            ),
            subtitle: Row(
              children: [
                CustomText(
                  text: 'by Sophia Ray',
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
                Padding(
                  padding: Utils.symmetric(h: 4.0),
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: grayColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                CustomText(
                  text: 'April 24, 2025',
                  color: grayColor,
                  fontSize: 12,
                ),
              ],
            ),
          ),
          CustomText(
            text:
                '“Absolutely love this! The fabric feels premium, and the fit is just perfect. !”',
            fontSize: 12,
          ),
          Utils.verticalSpace(16.0),

          Container(
            padding: Utils.symmetric(v: 8.0),
            decoration: BoxDecoration(
              border: Border.all(color: c666666),
              borderRadius: BorderRadius.circular(50.0),
            ),
            child: Row(
              mainAxisSize: .min,
              children: [
                CustomImage(path: KImages.reply),
                CustomText(text: 'Reply', color: c666666, fontSize: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
