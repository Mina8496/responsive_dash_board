import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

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
        showTitle: false,
        radius: activeIndex == 0 ? 60 : 50,
        value: 40,
        color: Color(0xFF208CC8),
      ),
      PieChartSectionData(
        showTitle: false,
        value: 25,
        radius: activeIndex == 1 ? 60 : 50,
        color: Color(0xfF4EB7F2),
      ),
      PieChartSectionData(
        showTitle: false,
        value: 20,
        radius: activeIndex == 2 ? 60 : 50,
        color: Color(0xFF064061),
      ),
      PieChartSectionData(
        showTitle: false,
        value: 22,
        radius: activeIndex == 3 ? 60 : 50,
        color: Color(0xFFE2DECD),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return AspectRatio(aspectRatio: 1, child: PieChart(getChartData));
  }
}
