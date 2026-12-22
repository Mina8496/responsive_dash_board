import 'package:flutter/material.dart';
import 'package:responsive_dash_board/model/all_expenses_item_header_model.dart';
import 'package:responsive_dash_board/utils/app_images.dart';
import 'package:responsive_dash_board/widgets/all_expenses_item.dart';

class AllExpensesItemListView extends StatefulWidget {
  const AllExpensesItemListView({super.key});

  @override
  State<AllExpensesItemListView> createState() =>
      _AllExpensesItemListViewState();
}

class _AllExpensesItemListViewState extends State<AllExpensesItemListView> {
  final List<AllExpensesItemHeaderModel> items = [
    AllExpensesItemHeaderModel(
      image: Assets.imagesMyInvestments,
      title: 'Balance',
      data: 'April 2022',
      prise: r'$20,129',
    ),
    AllExpensesItemHeaderModel(
      image: Assets.imagesCardReceive,
      title: 'Income',
      data: 'April 2022',
      prise: r'$20,129',
    ),
    AllExpensesItemHeaderModel(
      image: Assets.imagesCardSend,
      title: 'Expenses',
      data: 'April 2022',
      prise: r'$20,129',
    ),
  ];
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              updateIndex(0);
            },
            child: AllExpensesItem(
              itemModel: items[0],
              isSelected: selectedIndex == 0,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: GestureDetector(
            onTap: () {
              updateIndex(1);
            },
            child: AllExpensesItem(
              itemModel: items[1],
              isSelected: selectedIndex == 1,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: GestureDetector(
            onTap: () {
              updateIndex(2);
            },
            child: AllExpensesItem(
              itemModel: items[2],
              isSelected: selectedIndex == 2,
            ),
          ),
        ),
      ],
    );
    // return Row(
    //   children: items.asMap().entries.map((e) {
    //     int index = e.key;
    //     var item = e.value;
    //     return Expanded(
    //       child: GestureDetector(
    //         onTap: () {
    //           updateIndex(index);
    //         },
    //         child: Padding(
    //           padding: EdgeInsets.symmetric(horizontal: index == 1 ? 12.0 : 0),
    //           child: AllExpensesItem(
    //             itemModel: item,
    //             isSelected: selectedIndex == index,
    //           ),
    //         ),
    //       ),
    //     );
    //   }).toList(),
    //   // item
    //   //     .map((e) => Expanded(child: AllExpensesItem(itemModel: e)))
    //   //     .toList(),
    // );
    // return ListView.builder(
    //   shrinkWrap: false,
    //   scrollDirection: Axis.horizontal,
    //   physics: const NeverScrollableScrollPhysics(),
    //   itemCount: item.length,
    //   itemBuilder: (context, index) {
    //     return AllExpensesItem(itemModel: item[index]);
    //   },
    // );
  }

  void updateIndex(int index) {
    setState(() {
      selectedIndex = index;
    });
  }
}
