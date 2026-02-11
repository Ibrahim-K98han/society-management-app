import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/routes/route_names.dart';

import '../../../../utils/constraints.dart';
import '../../../../utils/k_images.dart';
import '../../../../utils/utils.dart';
import '../../../../widgets/custom_app_bar.dart';
import '../../../../widgets/custom_image.dart';
import '../../../../widgets/primary_button.dart';
import '../../../../widgets/selected_address_container_widget.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(
        title: 'Shipping Address',
        action: [
          Padding(
            padding: Utils.only(right: 20.0),
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, RouteNames.addAddressScreen);
              },
              child: Container(
                padding: Utils.all(value: 10.0),
                decoration: BoxDecoration(
                  color: textColor,
                  shape: BoxShape.circle,
                ),
                child: CustomImage(path: KImages.add),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: Utils.symmetric(v: 10.0),
        child: PrimaryButton(
          fontSize: 14,
          borderRadiusSize: 50.0,
          text: 'Save Change',
          onPressed: () {},
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF79C999), Color(0xFFECF5F4)],
          ),
        ),
        child: Padding(
          padding: Utils.symmetric(h: 14.0, v: 10.0),
          child: ListView(
            children: [
              Utils.verticalSpace(10.0),
              ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 8,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: Utils.only(bottom: 16.0),
                    child: SelectedAddressContainerWidget(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
