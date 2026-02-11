import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/utils/constraints.dart';
import 'package:hvisitor_society_flutter/utils/k_images.dart';
import 'package:hvisitor_society_flutter/utils/utils.dart';
import 'package:hvisitor_society_flutter/widgets/custom_image.dart';
import 'package:hvisitor_society_flutter/widgets/custom_text.dart';
import '../../../../routes/route_names.dart';
import '../../../../widgets/custom_app_bar.dart';
import '../../../../widgets/primary_button.dart';
import 'widget/cart_container_widget.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(
        title: 'Cart',
        action: [
          Padding(
            padding: Utils.only(right: 20.0),
            child: Container(
              padding: Utils.all(value: 8.0),
              decoration: BoxDecoration(
                color: whiteColor,
                shape: BoxShape.circle,
              ),
              child: CustomImage(path: KImages.trash),
            ),
          ),
        ],
      ),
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
            CustomText(
              text: 'Sub Total: \$${00}',
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            PrimaryButton(
              fontSize: 14,
              borderRadiusSize: 50.0,
              minimumSize: Size(116, 40),
              text: 'Check Out (0)',
              onPressed: () {
                Navigator.pushNamed(context, RouteNames.checkoutScreen);
              },
            ),
          ],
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
        child: Column(
          children: [
            Utils.verticalSpace(90.0),
            Padding(
              padding: Utils.only(left: 10.0),
              child: Row(
                children: [
                  Checkbox(
                    activeColor: primaryColor,
                    side: BorderSide(color: primaryColor, width: 1),
                    value: false,
                    onChanged: (value) {},
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  CustomText(text: 'All Select Product'),
                ],
              ),
            ),
            Utils.verticalSpace(0.0),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                itemCount: 4,
                itemBuilder: (context, index) {
                  return CartContainerWidget();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
