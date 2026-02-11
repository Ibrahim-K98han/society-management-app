import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/routes/route_names.dart';
import 'package:hvisitor_society_flutter/widgets/primary_button.dart';
import '../../../../utils/constraints.dart';
import '../../../../utils/k_images.dart';
import '../../../../utils/utils.dart';
import '../../../../widgets/custom_image.dart';
import '../../../../widgets/custom_text.dart';
import 'widget/header_section.dart';
import 'widget/review_rating_section.dart';
import 'widget/top_image_section.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  bool showAllReviews = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: cECF5F4,
      bottomNavigationBar: Container(
        padding: Utils.symmetric(),
        height: 90.0,
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(30.0),
            topLeft: Radius.circular(30.0),
          ),
          boxShadow: [
            BoxShadow(
              color: blackColor.withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, 4),
              spreadRadius: 2,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Column(
              mainAxisAlignment: .center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(50.0),
                  child: CustomImage(
                    path: KImages.profileImg,
                    width: 30,
                    height: 30,
                    fit: BoxFit.cover,
                  ),
                ),
                CustomText(text: 'Seller', fontSize: 12, color: c666666),
              ],
            ),
            Row(
              children: [
                PrimaryButton(
                  fontSize: 14,
                  borderRadiusSize: 50.0,
                  minimumSize: Size(116, 40),
                  text: 'Add to Cart',
                  onPressed: () {
                    Navigator.pushNamed(context, RouteNames.cartScreen);
                  },
                ),
                Utils.horizontalSpace(8.0),
                PrimaryButton(
                  fontSize: 14,
                  bgColor: textColor,
                  borderRadiusSize: 50.0,
                  minimumSize: Size(100, 40),
                  text: 'Buy Now',
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            ///Top Image Section
            TopImageSection(),

            ///Header Section
            HeaderSection(),

            ///Review Rating
            ListView.separated(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              physics: NeverScrollableScrollPhysics(),
              itemCount: showAllReviews ? 6 : 3,
              itemBuilder: (context, index) {
                return ReviewRatingSection();
              },
              separatorBuilder: (context, index) {
                return Divider(color: c666666.withValues(alpha: 0.1));
              },
            ),

            Utils.verticalSpace(10.0),
            if (6 > 3)
              Padding(
                padding: Utils.symmetric(v: 10.0),
                child: PrimaryButton(
                  bgColor: textColor,
                  borderRadiusSize: 50.0,
                  text: showAllReviews ? "Less Reviews" : "More Reviews",
                  onPressed: () {
                    setState(() {
                      showAllReviews = !showAllReviews;
                    });
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
