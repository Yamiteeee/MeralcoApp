import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../widgets/colors.dart';
import 'custom_text.dart';

class UsageChart extends StatelessWidget {
  const UsageChart({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const CustomText(
            text: "Electricity Usage",
            size: 18,
            weight: FontWeight.bold,
          ),

          const SizedBox(height: 20),

          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(

                gridData: FlGridData(show: false),

                titlesData: FlTitlesData(show: false),

                borderData: FlBorderData(show: false),

                lineBarsData: [

                  LineChartBarData(
                    isCurved: true,
                    color: AppColors.primary,
                    barWidth: 4,

                    spots: const [

                      FlSpot(0, 3),
                      FlSpot(1, 4),
                      FlSpot(2, 2),
                      FlSpot(3, 5),
                      FlSpot(4, 3),
                      FlSpot(5, 4)

                    ],
                  )

                ],
              ),
            ),
          )

        ],
      ),
    );
  }
}