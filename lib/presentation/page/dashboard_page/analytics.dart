import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:url_launcher/url_launcher.dart';

class Analyticspage extends StatefulWidget {
  const Analyticspage({super.key});

  @override
  State<Analyticspage> createState() => _AnalyticspageState();
}

class _AnalyticspageState extends State<Analyticspage> {
  // Theme Colors
  final Color primaryBlue = const Color(0xFF1976D2);
  final Color primaryTeal = const Color(0xFF26A69A);
  final Color warningOrange = const Color(0xFFFF9800);
  final Color dangerRed = const Color(0xFFE53935);
  final Color bgLight = const Color(0xFFF5F7FA);

  bool _isAnimated = false;

  @override
  void initState() {
    super.initState();
    // Animation trigger for charts
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _isAnimated = true;
        });
      }
    });
  }

  void _showBotDialog() {
    final Uri url = Uri.parse('https://kpi-dashboard.srm-tech.com/');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.smart_toy, color: Color(0xFF26A69A)),
            SizedBox(width: 10),
            Text("iDashboard AI Bot"),
          ],
        ),
        content: const Text(
          "Hi! I'm analyzing your thoughts and change into reality?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Not now"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: primaryTeal),
            onPressed: () async {
              Navigator.pop(context);
              if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
                debugPrint("Could not launch $url");
              }
            },
            child: const Text("Analyze", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      floatingActionButton: FloatingActionButton(
        onPressed: _showBotDialog,
        tooltip: 'AI Bot Assistant',
        backgroundColor: Colors.blue,
        elevation: 12,
        child: const Icon(Icons.smart_toy, color: Colors.white),
      ),
      body: RefreshIndicator(
        onRefresh: () async => print("Refresh triggered"),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Text(
                    'Unified QA & Delivery',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A3B5D),
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
              ),

              // Responsive Layout Container
              _buildResponsiveLayout(
                children: [
                  _buildChartCard(
                    title: "Sprint Progress",
                    subtitle: "JIRA Story Points",
                    chart: _SprintVelocityBarChart(animate: _isAnimated),
                  ),
                  _buildChartCard(
                    title: "Defect Severity",
                    subtitle: "Active Backlog",
                    chart: _DefectDonutChart(),
                  ),
                  _buildChartCard(
                    title: "CRQ Status",
                    subtitle: "ServiceNow Workflow",
                    chart: _ServiceNowPieChart(),
                  ),
                  _buildChartCard(
                    title: "Incidents/Release",
                    subtitle: "Stability Trend",
                    chart: _IncidentsBarChart(),
                  ),
                  _buildChartCard(
                    title: "Test Execution",
                    subtitle: "qTest Cycles",
                    chart: _TestExecutionChart(),
                  ),
                  _buildChartCard(
                    title: "Code Coverage",
                    subtitle: "SonarQube Build Trend",
                    chart: _CodeCoverageAreaChart(),
                  ),
                ],
              ),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }

  // UPDATED: Logic for 3 items per row on large screens
  Widget _buildResponsiveLayout({required List<Widget> children}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 700) {
          // Mobile: 1 per row
          return Column(
            children: children.map((e) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: e,
            )).toList(),
          );
        } else if (constraints.maxWidth < 1100) {
          // Tablet: 2 per row
          double itemWidth = (constraints.maxWidth - 16) / 2;
          return Wrap(
            spacing: 16,
            runSpacing: 16,
            children: children.map((e) => SizedBox(width: itemWidth - 1, child: e)).toList(),
          );
        } else {
          // Desktop: 3 per row
          double itemWidth = (constraints.maxWidth - 32) / 3;
          return Wrap(
            spacing: 16,
            runSpacing: 16,
            children: children.map((e) => SizedBox(width: itemWidth - 1, child: e)).toList(),
          );
        }
      },
    );
  }

  Widget _buildChartCard({
    required String title,
    required String subtitle,
    required Widget chart,
  }) {
    return Container(
      height: 300, // Balanced height for 3-column view
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            subtitle,
            style: TextStyle(fontSize: 11, color: Colors.grey[500]),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 20),
          Expanded(child: chart),
        ],
      ),
    );
  }
}

// --- Chart Classes ---

class _SprintVelocityBarChart extends StatelessWidget {
  final bool animate;
  const _SprintVelocityBarChart({required this.animate});

  @override
  Widget build(BuildContext context) => BarChart(
    swapAnimationDuration: const Duration(milliseconds: 800),
    swapAnimationCurve: Curves.easeOutQuart,
    BarChartData(
      alignment: BarChartAlignment.spaceAround,
      // Reduced maxY to make 1,2,3,4 more prominent if your data allows,
      // or keep it at 100 if your data is large.
      maxY: 100,
      titlesData: FlTitlesData(
        show: true,
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: (v, m) => Text(
              "S${v.toInt() + 10}",
              style: const TextStyle(fontSize: 9),
            ),
          ),
        ),
        // --- UPDATED LEFT TITLES ---
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 18, // Reduced space
            interval: 25,     // Adjust this interval based on your maxY (e.g., 25, 50, 75, 100)
            getTitlesWidget: (value, meta) {
              // This logic maps high values to simple 1, 2, 3, 4 labels
              if (value == 25) return const Text('1', style: TextStyle(fontSize: 10));
              if (value == 50) return const Text('2', style: TextStyle(fontSize: 10));
              if (value == 75) return const Text('3', style: TextStyle(fontSize: 10));
              if (value == 100) return const Text('4', style: TextStyle(fontSize: 10));
              return const SizedBox();
            },
          ),
        ),
        topTitles: const AxisTitles(),
        rightTitles: const AxisTitles(),
      ),
      gridData: const FlGridData(show: false),
      borderData: FlBorderData(show: false),
      barGroups: [
        _makeG(0, animate ? 70 : 0, animate ? 65 : 0),
        _makeG(1, animate ? 80 : 0, animate ? 78 : 0),
        _makeG(2, animate ? 75 : 0, animate ? 82 : 0),
      ],
    ),
  );

  BarChartGroupData _makeG(int x, double y1, double y2) => BarChartGroupData(
    x: x,
    barRods: [
      BarChartRodData(toY: y1, color: Colors.blueGrey[200]!, width: 6),
      BarChartRodData(toY: y2, color: const Color(0xFF1976D2), width: 6),
    ],
  );
}

class _DefectDonutChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) => PieChart(
    PieChartData(
      sectionsSpace: 2,
      centerSpaceRadius: 30,
      sections: [
        PieChartSectionData(color: Colors.red, value: 15, title: 'H', radius: 40, titleStyle: const TextStyle(fontSize: 10, color: Colors.white)),
        PieChartSectionData(color: Colors.orange, value: 25, title: 'M', radius: 40, titleStyle: const TextStyle(fontSize: 10, color: Colors.white)),
        PieChartSectionData(color: Colors.blue, value: 60, title: 'L', radius: 40, titleStyle: const TextStyle(fontSize: 10, color: Colors.white)),
      ],
    ),
  );
}

class _ServiceNowPieChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) => PieChart(
    PieChartData(
      sectionsSpace: 0,
      centerSpaceRadius: 0,
      sections: [
        PieChartSectionData(color: const Color(0xFF26A69A), value: 50, title: 'Done', radius: 60, titleStyle: const TextStyle(fontSize: 9)),
        PieChartSectionData(color: Colors.amber, value: 30, title: 'Pending', radius: 60, titleStyle: const TextStyle(fontSize: 9)),
        PieChartSectionData(color: Colors.blueAccent, value: 20, title: 'New', radius: 60, titleStyle: const TextStyle(fontSize: 9)),
      ],
    ),
  );
}

class _IncidentsBarChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) => BarChart(
    BarChartData(
      alignment: BarChartAlignment.center,
      maxY: 10,
      groupsSpace: 8,
      titlesData: const FlTitlesData(show: true, topTitles: AxisTitles(), rightTitles: AxisTitles()),
      gridData: const FlGridData(show: false),
      borderData: FlBorderData(show: false),
      barGroups: List.generate(6, (i) => BarChartGroupData(
        x: i,
        barRods: [BarChartRodData(toY: (i % 3 + 3).toDouble(), color: const Color(0xFFE53935), width: 10)],
      )),
    ),
  );
}

class _TestExecutionChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) => LineChart(
    LineChartData(
      minY: 0, maxY: 100,
      gridData: const FlGridData(show: true, drawVerticalLine: false),
      titlesData: const FlTitlesData(show: true, rightTitles: AxisTitles(), topTitles: AxisTitles()),
      borderData: FlBorderData(show: false),
      lineBarsData: [
        LineChartBarData(
          spots: const [FlSpot(0, 80), FlSpot(5, 95), FlSpot(10, 90)],
          isCurved: true, color: Colors.green, barWidth: 3, dotData: const FlDotData(show: false),
        ),
      ],
    ),
  );
}

class _CodeCoverageAreaChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) => LineChart(
    LineChartData(
      minY: 60, maxY: 100,
      titlesData: const FlTitlesData(show: true, rightTitles: AxisTitles(), topTitles: AxisTitles()),
      gridData: const FlGridData(show: false),
      borderData: FlBorderData(show: false),
      lineBarsData: [
        LineChartBarData(
          spots: const [FlSpot(0, 70), FlSpot(6, 85), FlSpot(12, 90)],
          isCurved: true, color: const Color(0xFF26A69A), barWidth: 3,
          belowBarData: BarAreaData(show: true, color: const Color(0xFF26A69A).withOpacity(0.2)),
        ),
      ],
    ),
  );
}