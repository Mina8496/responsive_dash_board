import 'package:flutter/material.dart';
import 'package:responsive_dash_board/model/all_expenses_item_header_model.dart';
import 'package:responsive_dash_board/utils/app_images.dart';
import 'package:responsive_dash_board/widgets/all_expenses_header.dart';
import 'package:responsive_dash_board/widgets/all_expenses_item.dart';

class AllExpenses extends StatelessWidget {
  const AllExpenses({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Column(
        children: [
          AllExpensesHeader(),
          AllExpensesItem(
            itemModel: AllExpensesItemHeaderModel(
              image: Assets.imagesCardReceive,
              title: 'Income',
              data: 'April 2022',
              prise: r'$20,129',
            ),
          ),
        ],
      ),
    );
  }
}
