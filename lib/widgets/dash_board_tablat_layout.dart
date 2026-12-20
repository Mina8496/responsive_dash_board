import 'package:flutter/material.dart';
import 'package:responsive_dash_board/widgets/custom_drawer.dart';
import 'package:responsive_dash_board/widgets/dash_board_mobile_layout.dart';

class DashBoardTablatLayout extends StatelessWidget {
  const DashBoardTablatLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: CustomDrawer()),
        SizedBox(width: 32),
        Expanded(flex: 3, child: DashBoardMobileLayout()),
        SizedBox(width: 32),
      ],
    );
  }
}
