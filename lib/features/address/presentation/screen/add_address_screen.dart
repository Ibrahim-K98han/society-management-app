import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/utils/constraints.dart';
import '../../../../utils/utils.dart';
import '../../../../widgets/custom_app_bar.dart';
import '../../../../widgets/primary_button.dart';

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({super.key});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(title: 'Add New Address'),
      bottomNavigationBar: Padding(
        padding: Utils.symmetric(v: 10.0),
        child: Row(
          mainAxisSize: .min,
          children: [
            Expanded(
              child: PrimaryButton(
                bgColor: Colors.transparent,
                fontSize: 16,
                textColor: redColor,
                borderRadiusSize: 50.0,
                text: 'Cancel',
                onPressed: () {},
              ),
            ),
            Expanded(
              child: PrimaryButton(
                fontSize: 16,
                borderRadiusSize: 50.0,
                text: 'Save Address',
                onPressed: () {},
              ),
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
        child: ListView(children: []),
      ),
    );
  }
}
