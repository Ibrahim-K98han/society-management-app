import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/utils/constraints.dart';
import '../../../../utils/utils.dart';
import '../../../../widgets/custom_app_bar.dart';
import '../../../../widgets/primary_button.dart';
import 'widget/payment_bottom_sheet.dart';
import 'widget/payment_summery_widge.dart';

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(title: 'Select Payment Method'),
      bottomNavigationBar: Padding(
        padding: Utils.symmetric(v: 10.0),
        child: PrimaryButton(
          fontSize: 14,
          borderRadiusSize: 50.0,
          text: 'Payment Now',
          onPressed: () {
            showModalBottomSheet(
              backgroundColor: whiteColor,
              context: context,
              isScrollControlled: true,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              builder: (context) {
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: PaymentBottomSheet(),
                );
              },
            );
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
          padding: Utils.symmetric(h: 14.0, v: 10.0),
          child: ListView(
            scrollDirection: Axis.vertical,
            children: [
              PaymentSummeryWidge(),
            ],
          ),
        ),
      ),
    );
  }
}
