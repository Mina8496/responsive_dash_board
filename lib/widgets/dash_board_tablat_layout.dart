import 'package:flutter/material.dart';
import 'package:responsive_dash_board/widgets/all_expenses_and_quick_in_voice_section.dart';
import 'package:responsive_dash_board/widgets/custom_drawer.dart';

class DashBoardTablatLayout extends StatelessWidget {
  const DashBoardTablatLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: CustomDrawer()),
        SizedBox(width: 32),
        Expanded(flex: 3, child: AllExpensesAndQuickInvoiceSection()),
        SizedBox(width: 32),
      ],
    );
  }
}
