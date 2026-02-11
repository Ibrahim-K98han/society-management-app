import 'dart:convert';

import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import 'constraints.dart';

class Utils {
  static final _selectedDate = DateTime.now();

  static final _initialTime = TimeOfDay.now();

  static String formatPrice(BuildContext context, var price) {
    //final currency = context.read<WebsiteSetupCubit>().setting!.currencyIcon;
    String currency = '\$';
    if (price is double) return '$currency${price.toStringAsFixed(0)}';
    if (price is String) {
      final p = double.tryParse(price) ?? 0;
      return '$currency${p.toStringAsFixed(0)}';
    }
    if (price is int) {
      return '$currency${price.toStringAsFixed(0)}';
    }
    return price.toStringAsFixed(0);
  }

  static Uri tokenWithCodeSearch(
      String url,
      String page,
      String search,
      String sort,
      List<String> categories,
      String minPrice,
      String maxPrice,
      String langCode,
      ) {
    // Map query parameters, including the car types
    final queryParams = {
      "from": page,
      "name": search,
      "sort": sort,
      "min_price": minPrice,
      "max_price": maxPrice,
      "lang_code": langCode,
    };
    if (categories.isNotEmpty) {
      for (int i = 0; i < categories.length; i++) {
        queryParams["category_id[$i]"] =
        categories[i]; // Use the feature directly
      }
    }

    return Uri.parse('$url?').replace(queryParameters: queryParams);
  }

  static Size mediaQuery(BuildContext context) => MediaQuery.sizeOf(context);

  static String formatPriceIcon(BuildContext context, var price) {
    // final currency =
    //     context.read<AppSettingCubit>().settingModel!.setting.currencyIcon;
    String currency = '\$';
    if (price is double) return currency + price.toStringAsFixed(1);
    if (price is String) {
      final p = double.tryParse(price) ?? 0.0;
      return currency + p.toStringAsFixed(1);
    }
    return currency + price.toStringAsFixed(1);
  }

  static void failureSnackBar(BuildContext context, String message) {
    final snackBar = SnackBar(
      /// need to set following properties for best effect of awesome_snackbar_content
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      content: AwesomeSnackbarContent(
        title: 'Oh Hey!!',
        message: message,
        contentType: ContentType.failure,
      ),
    );
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  static void successSnackBar(BuildContext context, String message) {
    final snackBar = SnackBar(
      /// need to set following properties for best effect of awesome_snackbar_content
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      content: AwesomeSnackbarContent(
        title: 'Oh Hey!!',
        message: message,
        contentType: ContentType.success,
      ),
    );
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  static prettyPrintJson(String responseBody) {
    try {
      final decoded = jsonDecode(responseBody);
      const encoder = JsonEncoder.withIndent('  ');
      final prettyJson = encoder.convert(decoded);
      debugPrint(prettyJson);
    } catch (e) {
      debugPrint(responseBody);
    }
  }

  static Uri tokenWithCode(String url, String token, String langCode) {
    return Uri.parse(
      '$url?',
    ).replace(queryParameters: {'token': token, 'lang_code': langCode});
  }

  static String formatDate(var date) {
    late DateTime _dateTime;
    if (date is String) {
      _dateTime = DateTime.parse(date);
    } else {
      _dateTime = date;
    }

    // return DateFormat.MMMEd().format(_dateTime.toLocal());
    return DateFormat.yMMMMd().format(_dateTime.toLocal());
  }

  static String timeAgo(var date) {
    late DateTime _dateTime;
    if (date is String) {
      _dateTime = DateTime.now();
    } else {
      _dateTime = date;
    }

    // return DateFormat.MMMEd().format(_dateTime.toLocal());
    return DateFormat.jm().format(_dateTime);
  }

  // static String timeAgo(String? time) {
  //   try {
  //     if (time == null) return '';
  //     return timeago.format(DateTime.parse(time));
  //   } catch (e) {
  //     return '';
  //   }
  // }

  static status(int i) {
    switch (i) {
      case 1:
        return 'Active';
      case 2:
        return 'Pending';
      case 3:
        return 'Completed';
      case 4:
        return 'Rejected';
      default:
        return 'No Status';
    }
  }

  // static statusTextColor(int i) {
  //   switch (i) {
  //     case 1:
  //       return greenColor;
  //     case 2:
  //       return secondaryColor;
  //     case 3:
  //       return primaryColor;
  //     case 4:
  //       return redColor;
  //     default:
  //       return transparent;
  //   }
  // }

  // static statusBgColor(int i) {
  //   switch (i) {
  //     case 1:
  //       return greenColor.withValues(alpha:  0.1);
  //     case 2:
  //       return secondaryColor.withValues(alpha:  0.1);
  //     case 3:
  //       return primaryColor.withValues(alpha:  0.1);
  //     case 4:
  //       return redColor.withValues(alpha:  0.1);
  //     default:
  //       return transparent;
  //   }
  // }

  static String convertToAgo(String? time) {
    Duration diff = DateTime.now().difference(DateTime.parse(time!));

    try {
      if (diff.inDays >= 1) {
        return '${diff.inDays} days ago';
      } else if (diff.inHours >= 1) {
        return '${diff.inHours} hours ago';
      } else if (diff.inMinutes >= 1) {
        return '${diff.inMinutes} minutes ago';
      } else if (diff.inSeconds >= 1) {
        return '${diff.inSeconds} seconds ago';
      } else {
        return 'Just Now';
      }
    } catch (e) {
      return '';
    }
  }

  static Widget verticalSpace(double size) {
    return SizedBox(height: size.h);
  }

  static Widget horizontalSpace(double size) {
    return SizedBox(width: size.w);
  }


  static Widget horizontalDivider() {
    return Divider(color: cEEEFF2);
  }




  static double hSize(double size) {
    return size.w;
  }

  static double vSize(double size) {
    return size.h;
  }

  static EdgeInsets symmetric({double h = 20.0, v = 0.0}) {
    return EdgeInsets.symmetric(
      horizontal: Utils.hPadding(size: h),
      vertical: Utils.vPadding(size: v),
    );
  }

  static double radius(double radius) {
    return radius.sp;
  }

  static BorderRadius borderRadius({double r = 10.0}) {
    return BorderRadius.circular(Utils.radius(r));
  }

  static EdgeInsets all({double value = 0.0}) {
    return EdgeInsets.all(value.dm);
  }

  static EdgeInsets only({
    double left = 0.0,
    double top = 0.0,
    double right = 0.0,
    double bottom = 0.0,
  }) {
    return EdgeInsets.only(
      left: left.w,
      top: top.h,
      right: right.w,
      bottom: bottom.h,
    );
  }

  static double vPadding({double size = 20.0}) {
    return size.h;
  }

  static double hPadding({double size = 20.0}) {
    return size.w;
  }

  static double toDouble(String? number) {
    try {
      if (number == null) return 0;
      return double.tryParse(number) ?? 0;
    } catch (e) {
      return 0;
    }
  }

  static double toInt(String? number) {
    try {
      if (number == null) return 0;
      return double.tryParse(number) ?? 0;
    } catch (e) {
      return 0;
    }
  }

  static TextStyle inputTextStyle() {
    return GoogleFonts.plusJakartaSans(
      fontSize: 16.0,
      fontWeight: FontWeight.w700,
      color: blackColor,
    );
  }

  static Future<DateTime?> selectDate(BuildContext context) => showDatePicker(
    context: context,
    initialDate: _selectedDate,
    firstDate: DateTime(1990, 1),
    lastDate: DateTime(2050),
  );

  static Future<TimeOfDay?> selectTime(BuildContext context) =>
      showTimePicker(context: context, initialTime: _initialTime);

  static void closeKeyBoard(BuildContext context) {
    FocusScope.of(context).requestFocus(FocusNode());
  }

  static loadingDialog(
      BuildContext context, {
        bool barrierDismissible = false,
      }) {
    // closeDialog(context);
    showCustomDialog(
      context,
      child: Container(
        height: 120,
        padding: const EdgeInsets.all(20),
        child: const Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(color: primaryColor),
              SizedBox(width: 15),
              Text('Please wait a moment'),
            ],
          ),
        ),
      ),
      barrierDismissible: barrierDismissible,
    );
  }

  static bool _isDialogShowing(BuildContext context) =>
      ModalRoute.of(context)?.isCurrent != true;

  static void closeDialog(BuildContext context) {
    if (_isDialogShowing(context)) {
      Navigator.pop(context);
    }
  }

  static Future showCustomDialog(
      BuildContext context, {
        Widget? child,
        bool barrierDismissible = false,
        Color bgColor = whiteColor,
      }) {
    return showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: bgColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: child,
        );
      },
    );
  }

  static void errorSnackBar(BuildContext context, String errorMsg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(errorMsg, style: const TextStyle(color: Colors.red)),
        ),
      );
  }

  static void showSnackBar(
      BuildContext context,
      String msg, [
        Color textColor = whiteColor,
      ]) {
    final snackBar = SnackBar(
      duration: const Duration(milliseconds: 800),
      content: Text(msg, style: TextStyle(color: textColor)),
    );
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  static void serviceUnAvailable(
      BuildContext context,
      String msg, [
        Color textColor = Colors.white,
      ]) {
    final snackBar = SnackBar(
      backgroundColor: Colors.red,
      duration: const Duration(milliseconds: 500),
      content: Text(msg, style: TextStyle(color: textColor)),
    );
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  static void showSnackBarWithAction(
      BuildContext context,
      String msg,
      VoidCallback onPress, [
        Color textColor = primaryColor,
      ]) {
    final snackBar = SnackBar(
      content: Text(msg, style: TextStyle(color: textColor)),
      action: SnackBarAction(label: 'Active', onPressed: onPress),
    );
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }
}
