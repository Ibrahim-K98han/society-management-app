import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/routes/route_names.dart';
import 'package:hvisitor_society_flutter/utils/k_images.dart';
import 'package:hvisitor_society_flutter/widgets/custom_image.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushNamedAndRemoveUntil(context, RouteNames.onboardScreen, (route) => false,);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CustomImage(
            path: KImages.splashBg,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Center(
            child: CustomImage(
              path: KImages.appLogo,
              width: 150,
              height: 32,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
