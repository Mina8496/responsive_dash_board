import 'package:flutter/material.dart';
import 'package:responsive_dash_board/model/drwer_item_model.dart';
import 'package:responsive_dash_board/utils/app_images.dart';
import 'package:responsive_dash_board/widgets/drawer_item.dart';

class DrawerItemListView extends StatefulWidget {
  const DrawerItemListView({super.key});

  @override
  State<DrawerItemListView> createState() => _DrawerItemListViewState();
}

class _DrawerItemListViewState extends State<DrawerItemListView> {
  int activeIndex = 0;

  final List<DrwerItemModel> item = [
    DrwerItemModel(title: 'Dashboard', iamge: Assets.imagesDashboard),
    DrwerItemModel(title: 'My Transaction', iamge: Assets.imagesMyTransaction),
    DrwerItemModel(title: 'Statistics', iamge: Assets.imagesStatistics),
    DrwerItemModel(title: 'Wallet Account', iamge: Assets.imagesWalletAccount),
    DrwerItemModel(title: 'My Investments', iamge: Assets.imagesMyInvestments),
  ];
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: item.length,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              
              if (activeIndex != index) {
                activeIndex = index;
              }
            });
          },
          child: Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: DrawerItem(
              drwerItemModel: item[index],
              isActive: activeIndex == index,
            ),
          ),
        );
      },
    );
  }
}
