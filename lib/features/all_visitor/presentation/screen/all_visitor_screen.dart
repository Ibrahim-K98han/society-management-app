import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/utils/constraints.dart';
import 'package:hvisitor_society_flutter/utils/utils.dart';
import 'package:hvisitor_society_flutter/widgets/custom_app_bar.dart';
import '../../../../widgets/custom_tab_bar.dart';
import 'widget/search_add_section.dart';
import 'widget/visitor_container_widget.dart';

class AllVisitorScreen extends StatefulWidget {
  const AllVisitorScreen({super.key});

  @override
  State<AllVisitorScreen> createState() => _AllVisitorScreenState();
}

class _AllVisitorScreenState extends State<AllVisitorScreen> {
  int currentTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: CustomAppBar(title: 'All Visitor'),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF79C999), Color(0xFFECF5F4)],
            ),
          ),
          child: Padding(
            padding: Utils.symmetric(),
            child: Column(
              children: [
                SearchAddSection(),
                Utils.verticalSpace(20.0),
                CustomTabBar(
                  tabs: ["All", "Approved", "Pending", "Cancel"],
                  selectedColor: primaryColor,
                  onTabChanged: (index) {
                    setState(() {
                      currentTabIndex = index;
                    });
                    print("Selected tab: $index");
                  },
                  backgroundColor: Colors.transparent,
                ),
                Utils.verticalSpace(14.0),
                Expanded(
                  child: IndexedStack(
                    index: currentTabIndex,
                    children: [
                      ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: 10,
                        itemBuilder: (context, index) {
                          return VisitorContainerWidget();
                        },
                      ),
                      ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: 10,
                        itemBuilder: (context, index) {
                          return VisitorContainerWidget();
                        },
                      ),
                      ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: 10,
                        itemBuilder: (context, index) {
                          return VisitorContainerWidget();
                        },
                      ),
                      ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: 10,
                        itemBuilder: (context, index) {
                          return VisitorContainerWidget();
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
