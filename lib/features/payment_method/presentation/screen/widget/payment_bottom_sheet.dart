import 'package:flutter/material.dart';

import '../../../../../utils/constraints.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widgets/custom_form.dart';
import '../../../../../widgets/custom_text.dart';
import '../../../../../widgets/primary_button.dart';

class PaymentBottomSheet extends StatelessWidget {
  const PaymentBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween(begin: const Offset(0, 1), end: Offset.zero),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOut,
      builder: (context, Offset value, child) {
        return FractionalTranslation(translation: value, child: child);
      },
      child: Container(
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomText(
                text: 'Payment Now',
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              Utils.horizontalDivider(),

              Utils.verticalSpace(20.0),
              CustomForm(
                label: 'Card Holder name',
                child: TextFormField(
                  decoration: InputDecoration(hintText: 'Name here'),
                ),
              ),
              Utils.verticalSpace(14.0),
              CustomForm(
                label: 'Card Number',
                child: TextFormField(
                  decoration: InputDecoration(hintText: 'Number here'),
                ),
              ),
              Utils.verticalSpace(14.0),
              Row(
                children: [
                  Expanded(
                    child: CustomForm(
                      label: 'Expire Date',
                      child: TextFormField(
                        decoration: InputDecoration(hintText: 'Expire Date'),
                      ),
                    ),
                  ),
                  Utils.horizontalSpace(8.0),
                  Expanded(
                    child: CustomForm(
                      label: 'CVV',
                      child: TextFormField(
                        decoration: InputDecoration(hintText: '000'),
                      ),
                    ),
                  ),
                ],
              ),
              Utils.verticalSpace(40.0),
              PrimaryButton(
                borderRadiusSize: 50.0,
                text: 'Payment',
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
