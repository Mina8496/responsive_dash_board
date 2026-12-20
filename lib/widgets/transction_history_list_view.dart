import 'package:flutter/material.dart';
import 'package:responsive_dash_board/model/transction_model.dart';
import 'package:responsive_dash_board/widgets/transction_item.dart';

class TransctionHistoryListView extends StatelessWidget {
  const TransctionHistoryListView({super.key});
  static const item = [
    TransctionModel(
      title: 'Cash Withdrawal',
      subTitle: '13 Apr, 2022 ',
      amount: r'$20,129',
      isWithdrawal: true,
    ),
    TransctionModel(
      title: 'Landing Page project',
      subTitle: '13 Apr, 2022 ',
      amount: r'$2,000',
      isWithdrawal: false,
    ),
    TransctionModel(
      title: 'Juni Mobile App project',
      subTitle: '13 Apr, 2022 ',
      amount: r'$20,129',
      isWithdrawal: false,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: item.map((e) => TransctionItem(transactionModel: e)).toList(),
    );

    // ListView.builder(
    //   itemCount: item.length,
    //   shrinkWrap: true,
    //   itemBuilder: (context, index) {
    //     return TransctionItem(transactionModel: item[index]);
    //   },
    // );
  }
}
