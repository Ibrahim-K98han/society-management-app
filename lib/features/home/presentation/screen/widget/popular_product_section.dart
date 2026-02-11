import 'package:flutter/material.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';
import '../../../../../widgets/custom_text.dart';
import '../../../../../widgets/heading_text_widget.dart';

class PopularProductSection extends StatelessWidget {
  const PopularProductSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<PopularProduct> service = [
      PopularProduct(
        persan: '25%',
        offerPrice: '140.99',
        img: KImages.p1,
        title: 'Custom Gold Woman Bag',
        price: '\$${150.99}',
        rating: '4.8',
        ratingCount: '379',
        categoryName: 'Hand Bag',
      ),
      PopularProduct(
        persan: '20%',
        offerPrice: '50.99',
        img: KImages.p2,
        title: 'Gold Plated Beauty Ring',
        price: '\$${59.99}',
        rating: '4.5',
        ratingCount: '400',
        categoryName: 'Ring',
      ),
      PopularProduct(
        persan: '30%',
        offerPrice: '250.99',
        img: KImages.p1,
        title: 'Folding Sofa Beauty Chair',
        price: '\$${300.99}',
        rating: '4.6',
        ratingCount: '300',
        categoryName: 'Sofa Chair',
      ),
      PopularProduct(
        persan: '50%',
        offerPrice: '140.99',
        img: KImages.p1,
        title: 'Huawei Watch GT 3 Pro',
        price: '\$${150.99}',
        rating: '4.8',
        ratingCount: '379',
        categoryName: 'Watch',
      ),
    ];
    return Column(
      children: [
        Utils.verticalSpace(10.0),
        Padding(
          padding: Utils.symmetric(),
          child: HeadingTextWidget(
            heading: 'Popular Product\'s',
            subHeading: 'View All',
            onTap: () {

            },
          ),
        ),
        GridView.builder(
          shrinkWrap: true,
          primary: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 0,
            childAspectRatio: 0.63,
          ),
          padding: Utils.symmetric(v: 10.0),
          itemCount: service.length,
          itemBuilder: (context, index) {
            final item = service[index];
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Center(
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
                            width: 160,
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
                      mainAxisAlignment: .spaceBetween,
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
          },
        ),
        Utils.verticalSpace(10.0),
      ],
    );
  }
}

class PopularProduct {
  final String persan;
  final String img;
  final String categoryName;
  final String rating;
  final String ratingCount;
  final String title;
  final String price;
  final String offerPrice;

  PopularProduct({
    required this.img,
    required this.title,
    required this.price,
    required this.rating,
    required this.ratingCount,
    required this.categoryName,
    required this.persan,
    required this.offerPrice,
  });
}
