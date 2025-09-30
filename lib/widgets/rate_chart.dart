import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../models/currency.dart';

class RateChart extends StatelessWidget {
  final Currency fromCurrency;
  final Currency toCurrency;
  final double rate;

  const RateChart({
    super.key,
    required this.fromCurrency,
    required this.toCurrency,
    required this.rate,
  });

  @override
  Widget build(BuildContext context) {
    // Use the passed parameters instead of accessing the provider directly
    final mockData = _generateMockData(rate);


    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${fromCurrency.code}/${toCurrency.code} Exchange Rate',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Current Rate: 1 ${fromCurrency.code} = ${rate.toStringAsFixed(4)} ${toCurrency.code}',
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: true,
                  horizontalInterval: 1,
                  verticalInterval: 1,
                ),
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index >= 0 && index < mockData.length && index % 2 == 0) {
                          return SideTitleWidget(
                            axisSide: meta.axisSide,
                            child: Text(
                              DateFormat('dd/MM').format(
                                DateTime.now().subtract(Duration(days: mockData.length - 1 - index)),
                              ),
                              style: const TextStyle(fontSize: 10),
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        return SideTitleWidget(
                          axisSide: meta.axisSide,
                          child: Text(
                            value.toStringAsFixed(2),
                            style: const TextStyle(fontSize: 10),
                          ),
                        );
                      },
                      reservedSize: 40,
                    ),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border.all(color: const Color(0xff37434d)),
                ),
                minX: 0,
                maxX: mockData.length.toDouble() - 1,
                minY: _getMinY(mockData) * 0.95,
                maxY: _getMaxY(mockData) * 1.05,
                lineBarsData: [
                  LineChartBarData(
                    spots: _createSpots(mockData),
                    isCurved: true,
                    color: Theme.of(context).primaryColor,
                    barWidth: 2,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      color: Theme.of(context).primaryColor.withOpacity(0.2),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Note: This chart shows simulated data for demonstration purposes.',
            style: TextStyle(
              fontSize: 12,
              fontStyle: FontStyle.italic,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  // Generate mock data for the chart
  List<double> _generateMockData(double currentRate) {
    final random = DateTime.now().millisecondsSinceEpoch % 1000 / 1000;
    final data = <double>[];
    
    // Generate 7 days of mock data
    for (int i = 0; i < 7; i++) {
      // Create some random fluctuation around the current rate
      final fluctuation = (random * 0.1) - 0.05; // -5% to +5%
      final dayOffset = (i - 3) * 0.01; // Trend over time
      final rate = currentRate * (1 + fluctuation + dayOffset);
      data.add(rate);
    }
    
    return data;
  }

  // Create spots for the chart
  List<FlSpot> _createSpots(List<double> data) {
    final spots = <FlSpot>[];
    for (int i = 0; i < data.length; i++) {
      spots.add(FlSpot(i.toDouble(), data[i]));
    }
    return spots;
  }

  // Get minimum Y value
  double _getMinY(List<double> data) {
    return data.reduce((curr, next) => curr < next ? curr : next);
  }

  // Get maximum Y value
  double _getMaxY(List<double> data) {
    return data.reduce((curr, next) => curr > next ? curr : next);
  }
}
