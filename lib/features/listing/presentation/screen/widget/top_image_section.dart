import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_image.dart';
import '../../../../../widgets/custom_text.dart';

class TopImageSection extends StatefulWidget {
  const TopImageSection({super.key});

  @override
  State<TopImageSection> createState() => _TopImageSectionState();
}

class _TopImageSectionState extends State<TopImageSection> {
  int currentIndex = 0;

  final List<String> images = [KImages.p1, KImages.p2, KImages.p3];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Utils.symmetric(),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(20.0),
          bottomLeft: Radius.circular(20.0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Utils.verticalSpace(40.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: CustomImage(path: KImages.arrowBack),
              ),
              CustomText(text: '', fontSize: 16, fontWeight: FontWeight.w500),
              Container(
                padding: Utils.all(value: 4.0),
                decoration: BoxDecoration(
                  color: cECF5F4,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.favorite_border),
              ),
            ],
          ),
          Column(
            children: [
              CarouselSlider(
                options: CarouselOptions(
                  height: 220,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 1,
                  onPageChanged: (index, reason) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                ),
                items: images.map((img) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      img,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  );
                }).toList(),
              ),
              Utils.verticalSpace(10.0),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  CustomText(text: ''),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: images.asMap().entries.map((entry) {
                      return Container(
                        width: currentIndex == entry.key ? 12 : 8,
                        height: 8,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: currentIndex == entry.key
                              ? textColor
                              : Colors.grey,
                        ),
                      );
                    }).toList(),
                  ),
                  Container(
                    padding: Utils.symmetric(h: 8.0, v: 2.0),
                    decoration: BoxDecoration(
                      color: textColor.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(50.0),
                    ),
                    child: CustomText(text: '2/5', color: whiteColor),
                  ),
                ],
              ),
            ],
          ),
          Utils.verticalSpace(10.0),
        ],
      ),
    );
  }
}
