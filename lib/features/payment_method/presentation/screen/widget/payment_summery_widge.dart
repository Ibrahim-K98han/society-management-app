import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/utils/constraints.dart';
import 'package:hvisitor_society_flutter/utils/k_images.dart';
import 'package:hvisitor_society_flutter/utils/utils.dart';
import 'package:hvisitor_society_flutter/widgets/custom_image.dart';
import 'package:hvisitor_society_flutter/widgets/custom_text.dart';
import '../../../../checkout/presentation/screen/widget/summery_row_widget.dart';

class PaymentSummeryWidge extends StatefulWidget {
  const PaymentSummeryWidge({super.key});

  @override
  State<PaymentSummeryWidge> createState() => _PaymentSummeryWidgeState();
}

class _PaymentSummeryWidgeState extends State<PaymentSummeryWidge> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Utils.symmetric(h: 14.0, v: 14.0),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          CustomText(text: 'Payment Method', fontWeight: FontWeight.w500),
          Utils.horizontalDivider(),

          // ListView.separated(
          //   shrinkWrap: true,
          //   padding: EdgeInsets.zero,
          //   physics: NeverScrollableScrollPhysics(),
          //   itemCount: 2,
          //   itemBuilder: (context, index) {
          //     return CheckoutItemWidget();
          //   },
          //   separatorBuilder: (context, index) {
          //     return Utils.horizontalDivider();
          //   },
          // ),
          CustomImage(path: KImages.payments),
          Utils.verticalSpace(14.0),
          CustomImage(path: KImages.payments),
          
          Utils.verticalSpace(20.0),
          CustomText(text: 'Summery', fontWeight: FontWeight.w500),
          Utils.horizontalDivider(),
          SummeryRowWidget(title: 'Item Total', value: '\$${239.97}'),
          SummeryRowWidget(title: 'Shipping Fee', value: '\$${59.26}'),
          SummeryRowWidget(title: 'Discount', value: '\$${59.26}'),
          Utils.horizontalDivider(),
          SummeryRowWidget(
            title: 'Subtotal',
            value: '\$${194.26}',
            titleFontSize: 14,
            titleColor: textColor,
            titleFontWeight: FontWeight.w500,
            valueFontSize: 14,
            valueFontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}
