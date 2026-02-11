import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/utils/constraints.dart';
import 'package:hvisitor_society_flutter/utils/utils.dart';
import 'package:hvisitor_society_flutter/widgets/custom_text.dart';

import 'apply_coupon_widget.dart';
import 'checkout_item_widget.dart';
import 'summery_row_widget.dart';

class ProductSummaryWidget extends StatefulWidget {
  const ProductSummaryWidget({super.key});

  @override
  State<ProductSummaryWidget> createState() => _ProductSummaryWidgetState();
}

class _ProductSummaryWidgetState extends State<ProductSummaryWidget> {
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
          CustomText(text: 'Products', fontWeight: FontWeight.w500),
          Utils.horizontalDivider(),
          ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: NeverScrollableScrollPhysics(),
            itemCount: 2,
            itemBuilder: (context, index) {
              return CheckoutItemWidget();
            },
            separatorBuilder: (context, index) {
              return Utils.horizontalDivider();
            },
          ),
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
          Utils.verticalSpace(20.0),
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              CustomText(text: 'Promo Codes', fontSize: 12),
              GestureDetector(
                onTap: () {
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
                        child: ApplyCouponWidget(),
                      );
                    },
                  );
                },
                child: Row(
                  children: [
                    CustomText(
                      text: 'Enter Code',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: primaryColor,
                    ),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 14,
                      color: primaryColor,
                    ),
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
