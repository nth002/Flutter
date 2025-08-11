import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class GolfStatsPage extends StatelessWidget {
  const GolfStatsPage({super.key});

  @override
  Widget build(BuildContext context) {
        final theme = Theme.of(context);
    final darkTheme = ThemeData.dark().copyWith(
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        color: Colors.grey[900],
      ),
    );

    return Theme(
      data: darkTheme,
      child: Scaffold(
        backgroundColor: Colors.grey[850],
        
        body: Padding(
          padding: const EdgeInsets.only(bottom: 80), // Space for bottom nav
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Summary Cards Row
                _buildSummarySection(theme),
                const SizedBox(height: 24),
                
                // Main Performance Charts
                _buildPerformanceSection(theme),
                const SizedBox(height: 24),
                
                // Recent Rounds Table
                _buildRecentRoundsSection(theme),
                const SizedBox(height: 24), // Extra space at bottom
              ],
            ),
          ),
        ),
      ),
    );
  }

  // [Keep all other methods exactly the same as in your preferred version]
  Widget _buildSummarySection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'OVERVIEW',
          style: theme.textTheme.labelLarge?.copyWith(
            color: Colors.grey[400],
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildSummaryCard(
                "Handicap", 
                "+12.4", 
                "▲ 1.2 from last month", 
                Icons.trending_up,
                Colors.green[400]!,
              ),
              const SizedBox(width: 12),
              _buildSummaryCard(
                "Avg. Score", 
                "84.3", 
                "▼ 2.1 from last month", 
                Icons.trending_down,
                Colors.red[400]!,
              ),
              const SizedBox(width: 12),
              _buildSummaryCard(
                "Fairways Hit", 
                "62%", 
                "▲ 5% from last month", 
                Icons.trending_up,
                Colors.green[400]!,
              ),
              const SizedBox(width: 12),
              _buildSummaryCard(
                "GIR", 
                "48%", 
                "▼ 3% from last month", 
                Icons.trending_down,
                Colors.red[400]!,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPerformanceSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'PERFORMANCE METRICS',
          style: theme.textTheme.labelLarge?.copyWith(
            color: Colors.grey[400],
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 16),
        _buildChartCard(
          "Score Trend (Last 10 Rounds)",
          SizedBox(
            height: 250,
            child: _buildScoreTrendChart(theme),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildChartCard(
                "Skill Assessment",
                SizedBox(
                  height: 250,
                  child: _buildRadarChart(theme),
                ),
              ),
            ),
            const SizedBox(width: 16),
        
          ],
        ),
      ],
    );
  }

  Widget _buildRecentRoundsSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'RECENT ROUNDS',
          style: theme.textTheme.labelLarge?.copyWith(
            color: Colors.grey[400],
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 16),
        _buildRecentRoundsTable(theme),
      ],
    );
  }

  Widget _buildSummaryCard(String title, String value, String subtitle, IconData icon, Color color) {
    return SizedBox(
      width: 180,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  Icon(icon, size: 18, color: color),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[400],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChartCard(String title, Widget chart) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            chart,
          ],
        ),
      ),
    );
  }

  Widget _buildScoreTrendChart(ThemeData theme) {
    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: true,
          horizontalInterval: 5,
          verticalInterval: 1,
          getDrawingHorizontalLine: (value) {
            return FlLine(
              color: Colors.grey[800]!,
              strokeWidth: 1,
            );
          },
          getDrawingVerticalLine: (value) {
            return FlLine(
              color: Colors.grey[800]!,
              strokeWidth: 1,
            );
          },
        ),
        titlesData: FlTitlesData(
          show: true,
          rightTitles:  AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles:  AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 22,
              getTitlesWidget: (value, meta) {
                return Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    'R${value.toInt() + 1}',
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 10,
                    ),
                  ),
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Text(
                    value.toInt().toString(),
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 10,
                    ),
                  ),
                );
              },
              reservedSize: 28,
            ),
          ),
        ),
        borderData: FlBorderData(
          show: true,
          border: Border.all(color: Colors.grey[700]!, width: 1),
        ),
        minX: 0,
        maxX: 9,
        minY: 70,
        maxY: 95,
        lineBarsData: [
          LineChartBarData(
            spots: const [
              FlSpot(0, 78),
              FlSpot(1, 82),
              FlSpot(2, 76),
              FlSpot(3, 75),
              FlSpot(4, 80),
              FlSpot(5, 79),
              FlSpot(6, 77),
              FlSpot(7, 74),
              FlSpot(8, 72),
              FlSpot(9, 70),
            ],
            isCurved: true,
            color: Colors.blueAccent,
            barWidth: 3,
            isStrokeCapRound: true,
            dotData:  FlDotData(show: true),
            belowBarData: BarAreaData(
              show: true,
              color: Colors.blueAccent.withOpacity(0.1),
            ),
          ),
          LineChartBarData(
            spots: const [
              FlSpot(0, 85),
              FlSpot(1, 83),
              FlSpot(2, 84),
              FlSpot(3, 82),
              FlSpot(4, 81),
              FlSpot(5, 80),
              FlSpot(6, 79),
              FlSpot(7, 78),
              FlSpot(8, 77),
              FlSpot(9, 76),
            ],
            isCurved: true,
            color: Colors.greenAccent,
            barWidth: 3,
            isStrokeCapRound: true,
            dotData:  FlDotData(show: true),
            belowBarData: BarAreaData(
              show: true,
              color: Colors.greenAccent.withOpacity(0.1),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRadarChart(ThemeData theme) {
    return RadarChart(
      RadarChartData(
        dataSets: [
          RadarDataSet(
            dataEntries: [
              const RadarEntry(value: 8),
              const RadarEntry(value: 6),
              const RadarEntry(value: 7),
              const RadarEntry(value: 9),
              const RadarEntry(value: 5),
            ],
            borderColor: Colors.blueAccent,
            borderWidth: 2,
            fillColor: Colors.blueAccent.withOpacity(0.3),
          ),
          RadarDataSet(
            dataEntries: [
              const RadarEntry(value: 6),
              const RadarEntry(value: 7),
              const RadarEntry(value: 5),
              const RadarEntry(value: 8),
              const RadarEntry(value: 6),
            ],
            borderColor: Colors.greenAccent,
            borderWidth: 2,
            fillColor: Colors.greenAccent.withOpacity(0.3),
          ),
        ],
        radarBackgroundColor: Colors.transparent,
        borderData:  FlBorderData(show: false),
        radarBorderData: BorderSide(color: Colors.grey[700]!, width: 1),
        titlePositionPercentageOffset: 0.2,
        getTitle: (index, angle) {
          final categories = ['Driving', 'Approach', 'Short Game', 'Putting', 'Recovery'];
          return RadarChartTitle(
            text: categories[index],
            angle: angle,
          );
        },
        titleTextStyle: TextStyle(
          color: Colors.grey[400],
          fontSize: 10,
        ),
        tickCount: 4,
        ticksTextStyle: TextStyle(
          color: Colors.grey[400],
          fontSize: 8,
        ),
        tickBorderData: BorderSide(color: Colors.grey[700]!, width: 1),
      ),
    );
  }

  Widget _buildClubPerformanceChart(ThemeData theme) {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        barTouchData: BarTouchData(enabled: true),
        titlesData: FlTitlesData(
          show: true,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                final clubs = ['Driver', '3W', '5I', '7I', '9I', 'PW'];
                return Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    clubs[value.toInt()],
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 10,
                    ),
                  ),
                );
              },
            ),
          ),
          leftTitles:  AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles:  AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles:  AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(
          show: true,
          border: Border.all(color: Colors.grey[700]!, width: 1),
        ),
        barGroups: [
          BarChartGroupData(
            x: 0,
            barRods: [
              BarChartRodData(
                toY: 265,
                color: Colors.blueAccent,
                width: 12,
                borderRadius: BorderRadius.circular(4),
              )
            ],
          ),
          BarChartGroupData(
            x: 1,
            barRods: [
              BarChartRodData(
                toY: 230,
                color: Colors.blueAccent,
                width: 12,
                borderRadius: BorderRadius.circular(4),
              )
            ],
          ),
          BarChartGroupData(
            x: 2,
            barRods: [
              BarChartRodData(
                toY: 195,
                color: Colors.blueAccent,
                width: 12,
                borderRadius: BorderRadius.circular(4),
              )
            ],
          ),
          BarChartGroupData(
            x: 3,
            barRods: [
              BarChartRodData(
                toY: 165,
                color: Colors.blueAccent,
                width: 12,
                borderRadius: BorderRadius.circular(4),
              )
            ],
          ),
          BarChartGroupData(
            x: 4,
            barRods: [
              BarChartRodData(
                toY: 145,
                color: Colors.blueAccent,
                width: 12,
                borderRadius: BorderRadius.circular(4),
              )
            ],
          ),
          BarChartGroupData(
            x: 5,
            barRods: [
              BarChartRodData(
                toY: 125,
                color: Colors.blueAccent,
                width: 12,
                borderRadius: BorderRadius.circular(4),
              )
            ],
          ),
        ],
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 25,
          getDrawingHorizontalLine: (value) {
            return FlLine(
              color: Colors.grey[800]!,
              strokeWidth: 1,
            );
          },
        ),
      ),
    );
  }

  Widget _buildRecentRoundsTable(ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Course',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Date',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Score',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Putts',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const Divider(height: 24, color: Colors.grey),
            _buildRoundRow("Pebble Beach", "Jun 12", 84, 32),
            _buildRoundRow("Augusta National", "Jun 5", 89, 36),
            _buildRoundRow("St. Andrews", "May 28", 82, 30),
            _buildRoundRow("TPC Sawgrass", "May 21", 87, 34),
            _buildRoundRow("Bethpage Black", "May 14", 91, 38),
          ],
        ),
      ),
    );
  }

  Widget _buildRoundRow(String course, String date, int score, int putts) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              course,
              style: const TextStyle(color: Colors.white),
            ),
          ),
          Expanded(
            child: Text(
              date,
              style: const TextStyle(color: Colors.white),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Text(
              score.toString(),
              style: TextStyle(
                color: score <= 80 ? Colors.green[400] : Colors.red[400],
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Text(
              putts.toString(),
              style: TextStyle(
                color: putts <= 32 ? Colors.green[400] : Colors.red[400],
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}