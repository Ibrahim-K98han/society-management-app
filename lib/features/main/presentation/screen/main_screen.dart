import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/features/booking/presentation/screen/booking_screen.dart';
import 'package:hvisitor_society_flutter/features/message/presentation/screen/message_screen.dart';
import 'package:hvisitor_society_flutter/features/profile/presentation/screen/profile_screen.dart';
import 'package:hvisitor_society_flutter/features/save/presentation/screen/save_screen.dart';

import '../../../../widgets/exit_dialog.dart';
import '../../../home/presentation/screen/home_screen.dart';
import 'widget/bottom_navigation.dart';
import 'widget/main_controller.dart';
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final _homeController = MainController();
  late List<Widget> screenList;

  @override
  void initState() {
    super.initState();
    screenList = [
      const HomeScreen(),
      const SaveScreen(),
      const BookingScreen(),
      const MessageScreen(),
      const ProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        showDialog(context: context, builder: (context) => const ExitDialog());
        return true;
      },
      child: Scaffold(
        extendBody: true,
        backgroundColor: Colors.red,
        body: StreamBuilder<int>(
          initialData: 0,
          stream: _homeController.naveListener.stream,
          builder: (context, AsyncSnapshot<int> snapshot) {
            int item = snapshot.data ?? 0;
            return screenList[item];
          },
        ),
        bottomNavigationBar: const MyBottomNavigationBar(),
      ),
    );
  }
}
