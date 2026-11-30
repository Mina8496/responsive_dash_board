import 'package:flutter/material.dart';
import 'package:responsive_dash_board/model/all_expenses_item_header_model.dart';
import 'package:responsive_dash_board/widgets/in_active_all_expenses_item_and_active_all_expenses_item.dart';

class AllExpensesItem extends StatelessWidget {
  const AllExpensesItem({
    super.key,
    required this.itemModel,
    required this.isSelected,
  });

  final AllExpensesItemHeaderModel itemModel;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return isSelected
        ? ActiveAllExpensesItem(itemModel: itemModel)
        : InActiveAllExpensesItem(itemModel: itemModel);
  }
}
