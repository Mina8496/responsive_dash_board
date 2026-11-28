import 'package:flutter/material.dart';
import 'package:responsive_dash_board/model/drwer_item_model.dart';
import 'package:responsive_dash_board/widgets/actice_and_inactice_drawer.dart';

class DrawerItem extends StatelessWidget {
  const DrawerItem({
    super.key,
    required this.drwerItemModel,
    required this.isActive,
  });
  final DrwerItemModel drwerItemModel;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return isActive
        ? ActiveDrawerItem(drwerItemModel: drwerItemModel)
        : InActiveDrawerItem(drwerItemModel: drwerItemModel);
  }
}
