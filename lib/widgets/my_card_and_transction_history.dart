import 'package:flutter/material.dart';
import 'package:responsive_dash_board/widgets/custom_back_ground_container.dart';
import 'package:responsive_dash_board/widgets/my_card_section.dart';
import 'package:responsive_dash_board/widgets/transaction_history.dart';

class MyCardAndTransctionHistory extends StatelessWidget {
  const MyCardAndTransctionHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBackGroundContainer(
      child: Column(
        children: [
          MyCardSection(),
          Divider(height: 40, color: Color(0xFFF1F1F1)),
          TransactionHistory(),
        ],
      ),
    );
  }
}
