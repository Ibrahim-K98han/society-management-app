import 'package:flutter/material.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';
import '../../../../../widgets/custom_text.dart';
import '../../../../../widgets/heading_text_widget.dart';

class BestServiceSection extends StatelessWidget {
  const BestServiceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Service> service = [
      Service(
        img: KImages.s1,
        title: 'Premium Sofa Cleaning',
        price: '\$${150.99}',
        rating: '4.8',
        ratingCount: '379',
        categoryName: 'Sofa Cleaning',
      ),
      Service(
        img: KImages.s2,
        title: 'Washing his car garage',
        price: '\$${59.99}',
        rating: '4.5',
        ratingCount: '400',
        categoryName: 'Car Cleaning',
      ),
      Service(
        img: KImages.s3,
        title: 'Worker repairing AC air',
        price: '\$${300.99}',
        rating: '4.6',
        ratingCount: '300',
        categoryName: 'AC Repair',
      ),
      Service(
        img: KImages.s1,
        title: 'Premium Sofa Cleaning',
        price: '\$${150.99}',
        rating: '4.8',
        ratingCount: '379',
        categoryName: 'Sofa Cleaning',
      ),
      Service(
        img: KImages.s2,
        title: 'Washing his car garage',
        price: '\$${59.99}',
        rating: '4.5',
        ratingCount: '400',
        categoryName: 'Car Cleaning',
      ),
      Service(
        img: KImages.s3,
        title: 'Worker repairing AC air',
        price: '\$${300.99}',
        rating: '4.6',
        ratingCount: '300',
        categoryName: 'AC Repair',
      ),
    ];
    return Column(
      children: [
        Utils.verticalSpace(20.0),
        Padding(
          padding: Utils.symmetric(),
          child: HeadingTextWidget(
            heading: 'Best Services',
            subHeading: 'View All',
            onTap: () {},
          ),
        ),
        GridView.builder(
          shrinkWrap: true,
          primary: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.94,
          ),
          padding: Utils.symmetric(v: 10.0),
          itemCount: service.length,
          itemBuilder: (context, index) {
            final item = service[index];
            return Container(
              padding: Utils.symmetric(h: 10.0, v: 10.0),
              decoration: BoxDecoration(
                color: whiteColor,
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Center(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6.0),
                          child: CustomImage(path: item.img),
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
                        CustomText(
                          text: item.price,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: textColor,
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
              ),
            );
          },
        ),
        Utils.verticalSpace(10.0),
      ],
    );
  }
}

class Service {
  final String categoryName;
  final String title;
  final String img;
  final String price;
  final String rating;
  final String ratingCount;

  Service({
    required this.img,
    required this.title,
    required this.price,
    required this.rating,
    required this.ratingCount,
    required this.categoryName,
  });
}
