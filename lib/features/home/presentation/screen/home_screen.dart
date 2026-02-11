import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'widget/banner_section.dart';
import 'widget/best_service_section.dart';
import 'widget/event_section.dart';
import 'widget/home_appbar.dart';
import 'widget/notice_board_widget.dart';
import 'widget/payment_panic_btn.dart';
import 'widget/popular_product_section.dart';
import 'widget/recent_property_section.dart';
import 'widget/recent_visitor_widget.dart';
import 'widget/slider_section.dart';
import 'widget/top_listing_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xffB2DFC6), Color(0xffE8F1F0)],
              ),
            ),
          ),
          Column(
            crossAxisAlignment: .start,
            children: [
              HomeAppBar(),
              Expanded(
                child: ListView(
                  shrinkWrap: true,
                  primary: true,
                  physics: AlwaysScrollableScrollPhysics(),
                  children: [
                    ///Top Listing
                    TopListingSection(),

                    ///Recent Visitor
                    RecentVisitorWidget(),

                    ///Payment Panic Button
                    PaymentPanicBtn(),

                    /// Notice Board
                    NoticeBoardWidget(),

                    ///Banner
                    BannerSection(),

                    ///Best Service
                    BestServiceSection(),

                    ///Recent Property
                    RecentPropertySection(),

                    ///Popular Products
                    PopularProductSection(),

                    ///Slider
                    SliderSection(),

                    ///Event
                    EventSection(),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
