import 'package:flutter/material.dart';
import 'package:responsive_dash_board/model/transction_model.dart';
import 'package:responsive_dash_board/utils/app_styles.dart';

class TransctionItem extends StatelessWidget {
  const TransctionItem({super.key, required this.transactionModel});
  final TransctionModel transactionModel;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Color(0xFFFAFAFA),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ListTile(
        title: Text(transactionModel.title, style: AppStyles.styleSemiBold16(context)),
        subtitle: Text(
          transactionModel.subTitle,
          style: AppStyles.styleRegular16(context).copyWith(color: Color(0xFFAAAAAA)),
        ),
        trailing: Text(
          transactionModel.amount,
          style: AppStyles.styleSemiBold20(context).copyWith(
            color: transactionModel.isWithdrawal
                ? Color(0xFFF3735E)
                : Color(0xFF7DD97B),
          ),
        ),
      ),
    );
  }
}
