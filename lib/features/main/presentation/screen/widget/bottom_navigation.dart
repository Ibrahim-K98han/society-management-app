import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../utils/constraints.dart';
import '../../../../../utils/k_images.dart';
import 'main_controller.dart';


class MyBottomNavigationBar extends StatelessWidget {
  const MyBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = MainController();
    return Container(
      height: Platform.isAndroid ? 110 : 110,
      decoration: const BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
        boxShadow: [
          BoxShadow(
            color: grayColor,
            blurRadius: 6,
            offset: Offset(0, 4),
            spreadRadius: 0,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        child: StreamBuilder(
          initialData: 0,
          stream: controller.naveListener.stream,
          builder: (_, AsyncSnapshot<int> index) {
            int selectedIndex = index.data ?? 0;
            return BottomNavigationBar(
              backgroundColor: whiteColor,
              selectedItemColor: Color(0xff111827),
              type: BottomNavigationBarType.fixed,
              items: <BottomNavigationBarItem>[
                BottomNavigationBarItem(
                  label: 'Home',
                  icon: _navIcon(KImages.home, Color(0xff111827)),
                  activeIcon: _navIcon(KImages.homeActive, primaryColor),
                ),
                BottomNavigationBarItem(
                  label: 'Save',
                  icon: _navIcon(KImages.save, Color(0xff111827)),
                  activeIcon: _navIcon(KImages.saveActive, primaryColor),
                ),
                BottomNavigationBarItem(
                  label: 'Booking',
                  icon: _navIcon(KImages.booking, Color(0xff111827)),
                  activeIcon: _navIcon(KImages.bookingActive, primaryColor),
                ),
                BottomNavigationBarItem(
                  label: 'Message',
                  icon: _navIcon(KImages.message, Color(0xff111827)),
                  activeIcon: _navIcon(KImages.messageActive, primaryColor),
                ),  BottomNavigationBarItem(
                  label: 'Profile',
                  icon: _navIcon(KImages.profile, Color(0xff111827)),
                  activeIcon: _navIcon(KImages.profileActive, primaryColor),
                ),
              ],
              // type: BottomNavigationBarType.fixed,
              currentIndex: selectedIndex,
              onTap: (int index) {
                controller.naveListener.sink.add(index);
              },
            );
          },
        ),
      ),
    );
  }

  Widget _navIcon(String path, Color? color) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: SvgPicture.asset(path, color: color),
  );
}
