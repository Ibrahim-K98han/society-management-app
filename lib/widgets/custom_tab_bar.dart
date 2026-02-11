import 'package:flutter/material.dart';

import '../utils/constraints.dart';
import '../utils/utils.dart';
import 'custom_text.dart';

class CustomTabBar extends StatefulWidget {
  final List<String> tabs;
  final Function(int) onTabChanged;
  final Color selectedColor;
  final Color unselectedColor;
  final Color backgroundColor;
  final int initialIndex;

  const CustomTabBar({
    Key? key,
    required this.tabs,
    required this.onTabChanged,
    this.selectedColor = Colors.green,
    this.unselectedColor = Colors.black87,
    this.backgroundColor = const Color(0xFFE8E8E8),
    this.initialIndex = 0,
  }) : super(key: key);

  @override
  State<CustomTabBar> createState() => _CustomTabBarState();
}

class _CustomTabBarState extends State<CustomTabBar> {
  late int selectedIndex;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: BorderRadius.circular(50),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(
            widget.tabs.length,
                (index) => GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
                widget.onTabChanged(index);
              },
              child: Padding(
                padding: Utils.symmetric(h: 4.0),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: selectedIndex == index
                        ? widget.selectedColor
                        : whiteColor,

                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Padding(
                    padding: Utils.symmetric(h: 8.0),
                    child: CustomText(
                      text: widget.tabs[index],
                      textAlign: TextAlign.center,
                      color: selectedIndex == index
                          ? Colors.white
                          : widget.unselectedColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
