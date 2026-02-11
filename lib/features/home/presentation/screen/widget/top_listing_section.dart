import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/routes/route_names.dart';

import '../../../../../utils/k_images.dart';
import '../../../../../utils/utils.dart';
import 'home_top_horizontal_widget.dart';

class TopListingSection extends StatelessWidget {
  const TopListingSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<HomeTopData> data = [
      HomeTopData(icon: KImages.shop, label: 'Shop'),
      HomeTopData(icon: KImages.services, label: 'Services'),
      HomeTopData(icon: KImages.book, label: 'Booking'),
      HomeTopData(icon: KImages.property, label: 'Property'),
      HomeTopData(icon: KImages.myBills, label: 'My Bills'),
    ];
    return SizedBox(
      height: 70.0,
      child: ListView.builder(
        padding: Utils.symmetric(),
        primary: true,
        scrollDirection: Axis.horizontal,
        itemCount: data.length,
        itemBuilder: (context, index) {
          final item = data[index];
          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, RouteNames.listingScreen);
            },
            child: HomeTopHorizontalWidget(icon: item.icon, label: item.label),
          );
        },
      ),
    );
  }
}

class HomeTopData {
  final String icon;
  final String label;

  HomeTopData({required this.icon, required this.label});
}
