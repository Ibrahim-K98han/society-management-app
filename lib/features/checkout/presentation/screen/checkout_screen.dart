import 'package:flutter/material.dart';
import '../../../../routes/route_names.dart';
import '../../../../utils/constraints.dart';
import '../../../../utils/utils.dart';
import '../../../../widgets/custom_app_bar.dart';
import '../../../../widgets/custom_text.dart';
import '../../../../widgets/primary_button.dart';
import '../../../../widgets/selected_address_container_widget.dart';
import 'widget/product_summary_widget.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(title: 'Checkout'),
      bottomNavigationBar: Padding(
        padding: Utils.symmetric(v: 10.0),
        child: PrimaryButton(
          fontSize: 14,
          borderRadiusSize: 50.0,
          minimumSize: Size(116, 40),
          text: 'Process to Checkout',
          onPressed: () {
            Navigator.pushNamed(context, RouteNames.paymentMethodScreen);
          },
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
          padding: Utils.symmetric(v: 10.0),
          child: ListView(
            scrollDirection: Axis.vertical,
            children: [
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  CustomText(
                    text: 'Shipping Address',
                    fontWeight: FontWeight.w500,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, RouteNames.addressScreen);
                    },
                    child: Container(
                      padding: Utils.symmetric(h: 8.0, v: 4.0),
                      decoration: BoxDecoration(
                        color: textColor,
                        borderRadius: BorderRadius.circular(4.0),
                      ),
                      child: Center(
                        child: CustomText(
                          text: 'Change Address',
                          color: whiteColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Utils.verticalSpace(20.0),

              ///Selected Address Container
              SelectedAddressContainerWidget(),
              Utils.verticalSpace(26.0),

              ///Product Summery
              ProductSummaryWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
