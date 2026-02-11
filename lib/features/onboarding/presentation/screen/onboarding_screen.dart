import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hvisitor_society_flutter/routes/route_names.dart';
import 'package:hvisitor_society_flutter/utils/k_images.dart';
import 'package:hvisitor_society_flutter/utils/utils.dart';
import 'package:hvisitor_society_flutter/widgets/custom_image.dart';
import 'package:hvisitor_society_flutter/widgets/custom_text.dart';
import '../../../../utils/constraints.dart';
import '../../../../widgets/primary_button.dart';
import 'widget/dot_indicator_widget.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentPage);
  }

  List<Onboard> data = [
    Onboard(
      img: KImages.one,
      title: 'Mange your community',
      subTitle:
          'Discover a smarter way to handle property owners, services, and security all in one place.',
    ),
    Onboard(
      img: KImages.two,
      title: 'Your society, simplified!',
      subTitle:
          'Access all society management tools tailored to your property needs and goals right at your fingertips.',
    ),
    Onboard(
      img: KImages.three,
      title: 'Find your property services!',
      subTitle:
          'Explore hundreds of managed services and subscription plans tailored for your society all in one place.',
    ),
    Onboard(
      img: KImages.four,
      title: 'Start Your Journey Here',
      subTitle:
          'Login or create an account to get started. Enjoy secure access to personalized features anytime, anywhere.',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            physics: const ClampingScrollPhysics(),
            controller: _pageController,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Stack(
                fit: StackFit.expand,
                children: [
                  CustomImage(path: data[index].img, fit: BoxFit.cover),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.black.withOpacity(0.001), Colors.black],
                        stops: const [0.0, 0.8],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        CustomText(
                          text: data[index].title,
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          textAlign: TextAlign.center,
                        ),
                        Utils.verticalSpace(16.h),
                        CustomText(
                          text: data[index].subTitle,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 200.h),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
          // Skip button with SafeArea for responsiveness
          Positioned(
            top: MediaQuery.of(context).padding.top + 10.h,
            right: 20.w,
            child: _buildSkipButton(),
          ),
          Positioned(
            bottom: 20.h,
            left: 0,
            right: 0,
            child: Column(
              children: [
                _buildBottomButtonIndicator(data.length),
                SizedBox(height: 30.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: _currentPage == data.length - 1
                      ? Column(
                          children: [
                            PrimaryButton(
                              borderRadiusSize: 50.r,
                              text: 'Login',
                              textColor: whiteColor,
                              onPressed: () {
                                Navigator.pushNamedAndRemoveUntil(
                                  context,
                                  RouteNames.mainScreen,
                                  (route) => false,
                                );
                              },
                            ),
                            SizedBox(height: 12.h),
                            OutlinedButton(
                              onPressed: () {
                                Navigator.pushNamedAndRemoveUntil(
                                  context,
                                  RouteNames.mainScreen,
                                  (route) => false,
                                );
                              },
                              style: OutlinedButton.styleFrom(
                                minimumSize: Size(double.infinity, 52.h),
                                side: const BorderSide(color: Colors.white),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(50.r),
                                ),
                              ),
                              child: const CustomText(
                                text: 'Registration',
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        )
                      : PrimaryButton(
                          borderRadiusSize: 50.r,
                          text: 'Next',
                          textColor: whiteColor,
                          onPressed: () {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButtonIndicator(int totalPages) {
    return DotIndicatiorWidget(
      currentIndex: _currentPage,
      dotNumber: totalPages,
    );
  }

  Widget _buildSkipButton() {
    return Visibility(
      // visible: _currentPage != data.length - 1,
      child: GestureDetector(
        onTap: () {
          // Navigator.pushNamedAndRemoveUntil(
          //   context,
          //   RouteNames.loginScreen,
          //   (route) => false,
          // );
        },
        child: const CustomText(
          text: 'Skip',
          fontWeight: FontWeight.w400,
          fontSize: 18.0,
          color: Colors.white,
        ),
      ),
    );
  }
}

class Onboard {
  final String img;
  final String title;
  final String subTitle;

  Onboard({required this.img, required this.title, required this.subTitle});
}
