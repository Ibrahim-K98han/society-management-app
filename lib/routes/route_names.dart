import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/features/all_visitor/presentation/screen/all_visitor_screen.dart';
import 'package:hvisitor_society_flutter/features/all_visitor/presentation/screen/visitor_details_screen.dart';
import 'package:hvisitor_society_flutter/features/auth/presentation/screen/login_screen.dart';
import 'package:hvisitor_society_flutter/features/auth/presentation/screen/register_screen.dart';
import 'package:hvisitor_society_flutter/features/cart/presentation/screen/cart_screen.dart';
import 'package:hvisitor_society_flutter/features/listing/presentation/screen/details_screen.dart';
import 'package:hvisitor_society_flutter/features/listing/presentation/screen/listing_screen.dart';
import 'package:hvisitor_society_flutter/features/main/presentation/screen/main_screen.dart';
import '../features/address/presentation/screen/add_address_screen.dart';
import '../features/address/presentation/screen/address_screen.dart';
import '../features/all_visitor/presentation/screen/add_visitor_screen.dart';
import '../features/checkout/presentation/screen/checkout_screen.dart';
import '../features/onboarding/presentation/screen/onboarding_screen.dart';
import '../features/payment_method/presentation/screen/payment_method_screen.dart';
import '../features/splash/presentation/screen/splash_screen.dart';

class RouteNames {
  static const splashScreen = '/splashScreen';
  static const onboardScreen = '/onboardScreen';
  static const loginScreen = '/loginScreen';
  static const registerScreen = '/registerScreen';
  static const mainScreen = '/mainScreen';
  static const allVisitorScreen = '/allVisitorScreen';
  static const visitorDetailsScreen = '/visitorDetailsScreen';
  static const addVisitorScreen = '/addVisitorScreen';
  static const listingScreen = '/listingScreen';
  static const detailsScreen = '/detailsScreen';
  static const cartScreen = '/cartScreen';
  static const checkoutScreen = '/checkoutScreen';
  static const paymentMethodScreen = '/paymentMethodScreen';
  static const addressScreen = '/addressScreen';
  static const addAddressScreen = '/addAddressScreen';

  static Route<dynamic> generateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.splashScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const SplashScreen(),
        );
      case RouteNames.onboardScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const OnboardingScreen(),
        );
      case RouteNames.loginScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const LoginScreen(),
        );
      case RouteNames.registerScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const RegistrationScreen(),
        );
      case RouteNames.mainScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const MainScreen(),
        );
      case RouteNames.allVisitorScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const AllVisitorScreen(),
        );
      case RouteNames.visitorDetailsScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const VisitorDetailsScreen(),
        );
      case RouteNames.addVisitorScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const AddVisitorScreen(),
        );
      case RouteNames.listingScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const ListingScreen(),
        );
      case RouteNames.detailsScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const DetailsScreen(),
        );
      case RouteNames.cartScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const CartScreen(),
        );
      case RouteNames.checkoutScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const CheckoutScreen(),
        );
      case RouteNames.paymentMethodScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const PaymentMethodScreen(),
        );
      case RouteNames.addressScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const AddressScreen(),
        );
      case RouteNames.addAddressScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const AddAddressScreen(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No Route Found ${settings.name}')),
          ),
        );
    }
  }
}
