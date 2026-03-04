import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class DashboardCasePage extends StatefulWidget {
  const DashboardCasePage({super.key});

  @override
  State<DashboardCasePage> createState() => _DashboardCasePageState();
}

class _DashboardCasePageState extends State<DashboardCasePage> {
  // Theme Colors
  final Color primaryBlue = const Color(0xFF1976D2);
  final Color primaryTeal = const Color(0xFF26A69A);
  final Color bgLight = const Color(0xFFF8FAFC);

  bool _isAnimated = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) setState(() => _isAnimated = true);
    });
  }

  void _showBotDialog() {
    final Uri url = Uri.parse('https://kpi-dashboard.srm-tech.com/');
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.smart_toy, color: primaryTeal),
            const SizedBox(width: 10),
            const Text("iDashboard AI Bot"),
          ],
        ),
        content: const Text("Hi! I'm analyzing your thoughts and change into reality?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Not now")),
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
        backgroundColor: primaryBlue,
        elevation: 12,
        child: const Icon(Icons.smart_toy, color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Text(
                  'Unified QA & Delivery',
                  style:  TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A3B5D),
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            ),
            _buildResponsiveKPIGrid(),
            const SizedBox(height: 24),
            _buildChartGrid(context),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  // Helper for Chart Legend Items
  Widget _buildLegendItem(String label, Color color) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  // Modified Container to support Titles and Labels (Legends)
  Widget _buildChartContainer({required String title, required Widget child, List<Widget>? legends}) {
    return Container(
      height: 300,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(title,
                  style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (legends != null) Row(children: legends),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(child: child),
        ],
      ),
    );
  }

  Widget _buildChartGrid(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      double spacing = 16.0;
      double itemWidth;
      if (constraints.maxWidth > 1100) {
        itemWidth = (constraints.maxWidth - (spacing * 2)) / 3;
      } else if (constraints.maxWidth > 700) {
        itemWidth = (constraints.maxWidth - spacing) / 2;
      } else {
        itemWidth = constraints.maxWidth;
      }

      return Wrap(
        spacing: spacing,
        runSpacing: spacing,
        children: [
          SizedBox(width: itemWidth, child: _buildLineChartCard("Test Execution Trends (qTest)")),
          SizedBox(width: itemWidth, child: _buildPieChartCard("Defect Severity (JIRA)")),
          SizedBox(width: itemWidth, child: _buildBarChartCard("ServiceNow: CRQs vs Incidents")),
          SizedBox(width: itemWidth, child: _buildAreaChartCard("Defect Aging Trend (Avg Days)")),
          SizedBox(width: itemWidth, child: _buildCRQDistributionCard("CRQ Lifecycle Distribution")),
          SizedBox(width: itemWidth, child: _buildRecentActivity("Confluence Docs & Validation")),
        ],
      );
    });
  }

  // Charts with Labels Added
  Widget _buildLineChartCard(String title) {
    return _buildChartContainer(
      title: title,
      legends: [_buildLegendItem("Execution", Colors.teal)],
      child: LineChart(LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: _buildSimplifiedTitles(),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: const [FlSpot(0, 2), FlSpot(1, 4), FlSpot(2, 3), FlSpot(3, 6)],
            isCurved: true,
            color: Colors.teal,
            barWidth: 3,
            dotData: const FlDotData(show: false),
          ),
        ],
      )),
    );
  }

  Widget _buildPieChartCard(String title) {
    return _buildChartContainer(
      title: title,
      legends: [
        _buildLegendItem("Crit", Colors.red),
        _buildLegendItem("High", Colors.orange),
        _buildLegendItem("Med", Colors.blue),
      ],
      child: PieChart(PieChartData(
        sectionsSpace: 2,
        centerSpaceRadius: 30,
        sections: [
          PieChartSectionData(value: 20, color: Colors.red, title: 'C', radius: 40, titleStyle: const TextStyle(fontSize: 10, color: Colors.white)),
          PieChartSectionData(value: 30, color: Colors.orange, title: 'H', radius: 40, titleStyle: const TextStyle(fontSize: 10, color: Colors.white)),
          PieChartSectionData(value: 50, color: Colors.blue, title: 'M', radius: 40, titleStyle: const TextStyle(fontSize: 10, color: Colors.white)),
        ],
      )),
    );
  }

  Widget _buildBarChartCard(String title) {
    return _buildChartContainer(
      title: title,
      legends: [
        _buildLegendItem("CRQs", Colors.blue),
        _buildLegendItem("Incidents", Colors.redAccent),
      ],
      child: BarChart(BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: 20,
        titlesData: const FlTitlesData(show: true, leftTitles: AxisTitles(), topTitles: AxisTitles(), rightTitles: AxisTitles()),
        borderData: FlBorderData(show: false),
        gridData: const FlGridData(show: false),
        barGroups: [
          _makeGroupData(0, 10, 5),
          _makeGroupData(1, 15, 3),
          _makeGroupData(2, 8, 2),
        ],
      )),
    );
  }

  Widget _buildAreaChartCard(String title) {
    return _buildChartContainer(
      title: title,
      legends: [_buildLegendItem("Aging", Colors.orange)],
      child: LineChart(LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: _buildSimplifiedTitles(),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: const [FlSpot(0, 10), FlSpot(1, 15), FlSpot(2, 12), FlSpot(3, 18)],
            isCurved: true,
            color: Colors.orange,
            belowBarData: BarAreaData(show: true, color: Colors.orange.withOpacity(0.2)),
            dotData: const FlDotData(show: false),
          ),
        ],
      )),
    );
  }

  Widget _buildCRQDistributionCard(String title) {
    return _buildChartContainer(
      title: title,
      legends: [
        _buildLegendItem("New", Colors.purple),
        _buildLegendItem("Apprv", Colors.green),
        _buildLegendItem("Impl", Colors.amber),
      ],
      child: PieChart(PieChartData(
        centerSpaceRadius: 40,
        sections: [
          PieChartSectionData(value: 40, color: Colors.purple, title: '40%', radius: 25, titleStyle: const TextStyle(fontSize: 9, color: Colors.white)),
          PieChartSectionData(value: 35, color: Colors.green, title: '35%', radius: 25, titleStyle: const TextStyle(fontSize: 9, color: Colors.white)),
          PieChartSectionData(value: 25, color: Colors.amber, title: '25%', radius: 25, titleStyle: const TextStyle(fontSize: 9, color: Colors.white)),
        ],
      )),
    );
  }

  Widget _buildRecentActivity(String title) {
    return _buildChartContainer(
      title: title,
      legends: [_buildLegendItem("Active", Colors.blue)],
      child: ListView(
        shrinkWrap: true,
        children: [
          _activityItem("URS_v2.1", "Approved"),
          _activityItem("Risk_v1", "Review"),
          _activityItem("Test_Cycle_4", "Linked"),
        ],
      ),
    );
  }

  // UI Components
  Widget _buildKPICard(String title, String value, IconData icon, Color color, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const Spacer(),
              Text(subtitle, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Text(value, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(title, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildResponsiveKPIGrid() {
    return LayoutBuilder(builder: (context, constraints) {
      int count = constraints.maxWidth > 900 ? 4 : 2;
      return GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: count,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 2.5,
        children: [
          _buildKPICard("Sprint Velocity", "42 pts", Icons.bolt, Colors.blue, "Target: 45"),
          _buildKPICard("Open Incidents", "14", Icons.bug_report, Colors.red, "3 Critical"),
          _buildKPICard("CAB Status", "Approved", Icons.assignment_turned_in, Colors.green, "CRQ-9921"),
          _buildKPICard("Code Coverage", "84.2%", Icons.code, Colors.purple, "+2.1% (Sonar)"),
        ],
      );
    });
  }

  Widget _activityItem(String name, String status) {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.description, size: 18, color: Colors.blue),
      title: Text(name, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
        child: Text(status, style: const TextStyle(fontSize: 9, color: Colors.blue, fontWeight: FontWeight.bold)),
      ),
    );
  }

  FlTitlesData _buildSimplifiedTitles() {
    return FlTitlesData(
      leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          getTitlesWidget: (v, m) => Text("W${v.toInt() + 1}", style: const TextStyle(fontSize: 9)),
        ),
      ),
    );
  }

  BarChartGroupData _makeGroupData(int x, double y1, double y2) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(toY: y1, color: Colors.blue, width: 6, borderRadius: BorderRadius.circular(4)),
        BarChartRodData(toY: y2, color: Colors.redAccent, width: 6, borderRadius: BorderRadius.circular(4)),
      ],
    );
  }
}