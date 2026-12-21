import 'package:flutter/material.dart';
import 'package:responsive_dash_board/utils/sized_config.dart';
import 'package:responsive_dash_board/widgets/detailed_in_come_chrt.dart';
import 'package:responsive_dash_board/widgets/in_come_chart.dart';
import 'package:responsive_dash_board/widgets/in_come_details.dart';

class InComeSectionBody extends StatelessWidget {
  const InComeSectionBody({super.key});

  @override
  Widget build(BuildContext context) {
    MediaQuery.of(context).size.width;
    return SizedConfig.width > SizedConfig.desktop && SizedConfig.width < 1750
        ? Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: DetailedInComeChart(),
            ),
          )
        : Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(child: InComeChart()),
              Expanded(flex: 2, child: IncomeDetails()),
            ],
          );
  }
}
