import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/features/listing/presentation/screen/widget/shop_container_widget.dart';
import 'package:hvisitor_society_flutter/utils/constraints.dart';
import 'package:hvisitor_society_flutter/utils/k_images.dart';
import 'package:hvisitor_society_flutter/utils/utils.dart';
import 'package:hvisitor_society_flutter/widgets/custom_image.dart';
import 'package:hvisitor_society_flutter/widgets/custom_text.dart';
import '../../../home/presentation/screen/widget/popular_product_section.dart';
import '../../../home/presentation/screen/widget/slider_section.dart';
import 'widget/search_filter.dart';

class ListingScreen extends StatefulWidget {
  const ListingScreen({super.key});

  @override
  State<ListingScreen> createState() => _ListingScreenState();
}

class _ListingScreenState extends State<ListingScreen> {
  int selectedTabIndex = 0;

  final List<String> tabs = [
    'Shop',
    'Service',
    'Event',
    'Property',
    'My Bills',
  ];
  final List<String> tabIcons = [
    KImages.shop,
    KImages.services,
    KImages.book,
    KImages.property,
    KImages.myBills,
  ];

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cECF5F4,
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 210),
        child: Container(
          padding: Utils.symmetric(),
          decoration: BoxDecoration(
            color: cAADCC0,
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(20.0),
              bottomLeft: Radius.circular(20.0),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Utils.verticalSpace(50.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: CustomImage(path: KImages.arrowBack),
                  ),
                  CustomText(
                    text: 'Listing',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(width: 24),
                ],
              ),
              Utils.verticalSpace(20.0),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(tabs.length, (index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedTabIndex = index;
                      });
                    },
                    child: Column(
                      children: [
                        Container(
                          padding: Utils.all(value: 14.0),
                          decoration: BoxDecoration(
                            color: selectedTabIndex == index
                                ? primaryColor
                                : whiteColor,
                            shape: BoxShape.circle,
                          ),
                          child: CustomImage(
                            path: tabIcons[index],
                            color: selectedTabIndex == index
                                ? whiteColor
                                : null,
                          ),
                        ),
                        Utils.verticalSpace(4.0),
                        CustomText(
                          text: tabs[index],
                          fontSize: 10.0,
                          fontWeight: selectedTabIndex == index
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ],
                    ),
                  );
                }),
              ),
              Utils.verticalSpace(20.0),
              SearchFilter(),
            ],
          ),
        ),
      ),
      body: _buildTabContent(),
    );
  }

  Widget _buildTabContent() {
    switch (selectedTabIndex) {
      case 0:
        return _buildShopContent();
      case 1:
        return _buildServiceContent();
      case 2:
        return _buildEventContent();
      case 3:
        return _buildPropertyContent();
      case 4:
        return _buildBillContent();
      default:
        return _buildShopContent();
    }
  }

  Widget _buildShopContent() {
    return ListView(
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.63,
          ),
          padding: Utils.symmetric(v: 10.0, h: 20.0),
          itemCount: service.length,
          itemBuilder: (context, index) {
            final item = service[index];
            return ShopContainerWidget(item: item);
          },
        ),
        SliderSection(),
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.63,
          ),
          padding: Utils.symmetric(v: 10.0, h: 20.0),
          itemCount: service.length,
          itemBuilder: (context, index) {
            final item = service[index];
            return ShopContainerWidget(item: item);
          },
        ),
      ],
    );
  }

  Widget _buildServiceContent() {
    return ListView(
      padding: Utils.symmetric(v: 10.0, h: 20.0),
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.63,
          ),
          itemCount: 4,
          itemBuilder: (context, index) {
            final item = service[index];
            return ShopContainerWidget(item: item);
          },
        ),
      ],
    );
  }

  Widget _buildEventContent() {
    return ListView(
      padding: Utils.symmetric(v: 10.0, h: 20.0),
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.63,
          ),
          itemCount: 3,
          // Event items
          itemBuilder: (context, index) {
            final item = service[index];
            return ShopContainerWidget(item: item);
          },
        ),
      ],
    );
  }

  Widget _buildPropertyContent() {
    return ListView(
      padding: Utils.symmetric(v: 10.0, h: 20.0),
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.63,
          ),
          itemCount: 5,
          // Property items
          itemBuilder: (context, index) {
            final item = service[index];
            return ShopContainerWidget(item: item);
          },
        ),
      ],
    );
  }

  Widget _buildBillContent() {
    return ListView(
      padding: Utils.symmetric(v: 10.0, h: 20.0),
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.63,
          ),
          itemCount: 5,
          // Property items
          itemBuilder: (context, index) {
            final item = service[index];
            return ShopContainerWidget(item: item);
          },
        ),
      ],
    );
  }
}
