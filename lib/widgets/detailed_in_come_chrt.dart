import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:responsive_dash_board/utils/app_styles.dart';

class DetailedInComeChart extends StatefulWidget {
  const DetailedInComeChart({super.key});

  @override
  State<DetailedInComeChart> createState() => _DetailedInComeChartState();
}

class _DetailedInComeChartState extends State<DetailedInComeChart> {
  int activeIndex = -1;
  PieChartData get getChartData => PieChartData(
    sectionsSpace: 0,
    pieTouchData: PieTouchData(
      enabled: true,
      touchCallback: (p0, pieTouchResponse) {
        activeIndex =
            pieTouchResponse?.touchedSection?.touchedSectionIndex ?? -1;
        setState(() {});
      },
    ),
    sections: [
      PieChartSectionData(
        radius: activeIndex == 0 ? 60 : 50,
        value: 40,
        title: activeIndex == 0 ? 'Design service' : '40%',
        titleStyle: AppStyles.styleRegular14(context).copyWith(
          color: activeIndex == 0 ? Colors.black : Colors.white,
        ),
        titlePositionPercentageOffset: activeIndex == 0 ? 1.5 : null,
        color: Color(0xFF208CC8),
      ),
      PieChartSectionData(
        radius: activeIndex == 1 ? 60 : 50,
        value: 25,
        title: activeIndex == 1 ? 'Design product' : '25%',
        titleStyle: AppStyles.styleRegular14(context).copyWith(
          color: activeIndex == 1 ? Colors.black : Colors.white,
        ),
        titlePositionPercentageOffset: activeIndex == 1 ? 2 : null,
        color: Color(0xfF4EB7F2),
      ),
      PieChartSectionData(
        radius: activeIndex == 2 ? 60 : 50,
        value: 20,
        title: activeIndex == 2 ? 'Product royalti' : '20%',
        titleStyle: AppStyles.styleRegular14(context).copyWith(
          color: activeIndex == 2 ? Colors.black : Colors.white,
        ),
        titlePositionPercentageOffset: activeIndex == 2 ? 1.3 : null,
        color: Color(0xFF064061),
      ),
      PieChartSectionData(
        radius: activeIndex == 3 ? 60 : 50,
        value: 22,
        title: activeIndex == 3 ? 'Other' : '22%',
        titleStyle: AppStyles.styleRegular14(context).copyWith(
          color: activeIndex == 3 ? Colors.black : Colors.white,
        ),
        titlePositionPercentageOffset: activeIndex == 3 ? 1.5 : null,
        color: Color(0xFFE2DECD),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return AspectRatio(aspectRatio: 1, child: PieChart(getChartData));
  }
}
