import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:url_launcher/url_launcher.dart';

class StaticScreen extends StatefulWidget {
  const StaticScreen({super.key});

  @override
  State<StaticScreen> createState() => _StaticScreenState();
}

class _StaticScreenState extends State<StaticScreen> {
  // Theme Colors
  final Color primaryBlue = const Color(0xFF1976D2);
  final Color primaryTeal = const Color(0xFF26A69A);
  final Color bgLight = const Color(0xFFF5F7FA);

  bool _isAnimated = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _isAnimated = true;
        });
      }
    });
  }

  void _showBotDialog() {
    final Uri url = Uri.parse('https://kpi-dashboard.srm-tech.com/    ');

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
      backgroundColor: const Color(0xFFF8FAFC),
      floatingActionButton: FloatingActionButton(
        onPressed: _showBotDialog,
        tooltip: 'AI Bot Assistant',
        backgroundColor: primaryBlue,
        elevation: 18,
        child: const Icon(
          Icons.smart_toy,
          color: Colors.white,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Text(
                  'RDET Coverage',
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A3B5D),
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            ),

            // Row 1: Three charts (Risk Coverage + 2 others)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildSmallChart("Risk Coverage", const RiskCoverageChart())),
                const SizedBox(width: 16),
                Expanded(child: _buildSmallChart("Test Execution", const TestExecutionSmall())),
                const SizedBox(width: 16),
                Expanded(child: _buildSmallChart("Performance", const PerformanceChartSmall())),
              ],
            ),

            const SizedBox(height: 16),

            // Row 2: Three charts (Pie, Candlestick, Bar)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildSmallChart("Status Distribution", const PieChartSmall())),
                const SizedBox(width: 16),
                Expanded(child: _buildSmallChart("High risk Areas", const CandlestickChartSmall())),
                const SizedBox(width: 16),
                Expanded(child: _buildSmallChart("Traceability coverage", const BarChartSmall())),
              ],
            ),

            const SizedBox(height: 16),

            // Row 3: Modern Funnel Chart
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 400), // Adjust to match 1/3 of your screen
                      child: _buildSmallChart(
                        "Risk Validation Pipeline",
                        const ModernFunnelChart(),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildSmallChart(String title, Widget child) {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(height: 200, child: child),
          ],
        ),
      ),
    );
  }
}

// --- MODERN FUNNEL CHART (Adapted for card layout) ---
class ModernFunnelChart extends StatelessWidget {
  const ModernFunnelChart({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate proportional sizing based on available space
        final width = constraints.maxWidth * 0.75; // Reduced to make room for side labels
        final sectionHeight = constraints.maxHeight / 5;

        return Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Left side percentages
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  _SideLabel("95%"),
                  _SideLabel("75%"),
                  _SideLabel("55%"),
                  _SideLabel("35%"),
                ],
              ),
              const SizedBox(width: 8),
              // Funnel sections
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSection(width, sectionHeight, 0.95, 0.75, const Color(0xffe64a19), "Risk discovery"),
                  _buildSection(width, sectionHeight, 0.75, 0.55, const Color(0xffffb300), "Test Design"),
                  _buildSection(width, sectionHeight, 0.55, 0.35, const Color(0xff1976d2), "Execution Validation"),
                  _buildSection(width, sectionHeight, 0.35, 0.15, const Color(0xff8bc34a), " Monitoring"),
                ],
              ),
              const SizedBox(width: 8),
              // Right side percentages (or you can mirror left side)
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                // children: const [
                //   _SideLabel("→"),
                //   _SideLabel("→"),
                //   _SideLabel("→"),
                //   _SideLabel("→"),
                // ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSection(double maxWidth, double height, double topFactor, double bottomFactor,
      Color color, String text) {
    return Container(
      width: maxWidth * topFactor,
      height: height,
      margin: const EdgeInsets.symmetric(vertical: 1),
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(maxWidth * topFactor, height),
            painter: FunnelPainter(
              topWidth: maxWidth * topFactor,
              bottomWidth: maxWidth * bottomFactor,
              height: height,
              color: color,
            ),
          ),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// New widget for side labels
class _SideLabel extends StatelessWidget {
  final String text;

  const _SideLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40, // Match section height approximately
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1E293B),
        ),
      ),
    );
  }
}

class FunnelPainter extends CustomPainter {
  final double topWidth;
  final double bottomWidth;
  final double height;
  final Color color;

  FunnelPainter({
    required this.topWidth,
    required this.bottomWidth,
    required this.height,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    final topLeft = (size.width - topWidth) / 2;
    final bottomLeft = (size.width - bottomWidth) / 2;

    path.moveTo(topLeft, 0);
    path.lineTo(topLeft + topWidth, 0);
    path.lineTo(bottomLeft + bottomWidth, height);
    path.lineTo(bottomLeft, height);
    path.close();

    canvas.drawShadow(path, Colors.black12, 2, false);
    canvas.drawPath(path, paint);

    final borderPaint = Paint()
      ..color = Colors.white.withOpacity(0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;
    canvas.drawPath(path, borderPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
// Row 1 Charts
class TestExecutionSmall extends StatelessWidget {
  const TestExecutionSmall({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        _FunnelBlockSmall(text: "Passed", percentage: "69%", widthFactor: 1.0, color: Color(0xFF1FBBA6)),
        _FunnelBlockSmall(text: "Failed", percentage: "21%", widthFactor: 0.8, color: Color(0xFFFF4D2D)),
        _FunnelBlockSmall(text: "Blocked", percentage: "10%", widthFactor: 0.6, color: Color(0xFF0F3B53)),
      ],
    );
  }
}

class _FunnelBlockSmall extends StatelessWidget {
  final String text;
  final String percentage;
  final double widthFactor;
  final Color color;

  const _FunnelBlockSmall({
    required this.text,
    required this.percentage,
    required this.widthFactor,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            Text(
              percentage,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PerformanceChartSmall extends StatelessWidget {
  const PerformanceChartSmall({super.key});

  @override
  Widget build(BuildContext context) {
    return ScatterChart(
      ScatterChartData(
        scatterSpots: [
          _buildSpot(10, 25, Colors.blue),
          _buildSpot(15, 12, Colors.green),
          _buildSpot(22, 18, Colors.orange),
          _buildSpot(27, 28, Colors.red),
        ],
        minX: 5,
        maxX: 35,
        minY: 5,
        maxY: 35,
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                return Text(
                  value.toInt().toString(),
                  style: const TextStyle(fontSize: 10),
                );
              },
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                return Text(
                  value.toInt().toString(),
                  style: const TextStyle(fontSize: 10),
                );
              },
            ),
          ),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: true,
          getDrawingHorizontalLine: (v) => FlLine(
            color: Colors.grey[200]!,
            strokeWidth: 1,
          ),
        ),
        borderData: FlBorderData(show: false),
        scatterTouchData: ScatterTouchData(
          handleBuiltInTouches: true,
          touchTooltipData: ScatterTouchTooltipData(
            getTooltipColor: (ScatterSpot spot) => const Color(0xFF1E293B),
            getTooltipItems: (ScatterSpot spot) {
              return ScatterTooltipItem(
                'Value: ${spot.y.toInt()}',
                textStyle: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  ScatterSpot _buildSpot(double x, double y, Color color) {
    return ScatterSpot(
      x,
      y,
      dotPainter: FlDotCirclePainter(radius: 8, color: color, strokeWidth: 0),
    );
  }
}

// Row 2 Charts
class PieChartSmall extends StatelessWidget {
  const PieChartSmall({super.key});

  @override
  Widget build(BuildContext context) {
    return PieChart(
      PieChartData(
        sectionsSpace: 2,
        centerSpaceRadius: 30,
        sections: [
          PieChartSectionData(
            value: 40,
            title: '40%',
            color: const Color(0xFF6366F1),
            radius: 50,
            titleStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          PieChartSectionData(
            value: 30,
            title: '30%',
            color: const Color(0xFF26A69A),
            radius: 50,
            titleStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          PieChartSectionData(
            value: 20,
            title: '20%',
            color: const Color(0xFFFF7043),
            radius: 50,
            titleStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          PieChartSectionData(
            value: 10,
            title: '10%',
            color: const Color(0xFF78909C),
            radius: 50,
            titleStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class CandlestickChartSmall extends StatelessWidget {
  const CandlestickChartSmall({super.key});

  @override
  Widget build(BuildContext context) {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: 100,
        minY: 0,
        barTouchData: BarTouchData(enabled: false),
        titlesData: FlTitlesData(
          show: true,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                const days = ['M', 'T', 'W', 'T', 'F'];
                if (value.toInt() >= 0 && value.toInt() < days.length) {
                  return Text(
                    days[value.toInt()],
                    style: const TextStyle(fontSize: 10),
                  );
                }
                return const Text('');
              },
              reservedSize: 22,
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              interval: 25,
              getTitlesWidget: (value, meta) {
                return Text(
                  value.toInt().toString(),
                  style: const TextStyle(fontSize: 9),
                );
              },
            ),
          ),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        gridData: FlGridData(
          show: true,
          horizontalInterval: 25,
          getDrawingHorizontalLine: (value) => FlLine(
            color: Colors.grey.shade200,
            strokeWidth: 1,
          ),
        ),
        borderData: FlBorderData(show: false),
        barGroups: [
          _makeGroupData(0, 30, 70, const Color(0xFF26A69A)),
          _makeGroupData(1, 45, 85, const Color(0xFFFF7043)),
          _makeGroupData(2, 20, 60, const Color(0xFF26A69A)),
          _makeGroupData(3, 35, 75, const Color(0xFF26A69A)),
          _makeGroupData(4, 25, 55, const Color(0xFFFF7043)),
        ],
      ),
    );
  }

  BarChartGroupData _makeGroupData(int x, double low, double high, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          fromY: low,
          toY: high,
          color: color,
          width: 12,
          borderRadius: BorderRadius.circular(2),
        ),
      ],
    );
  }
}

class BarChartSmall extends StatelessWidget {
  const BarChartSmall({super.key});

  @override
  Widget build(BuildContext context) {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: 20,
        barTouchData: BarTouchData(enabled: false),
        titlesData: FlTitlesData(
          show: true,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                const months = ['J', 'F', 'M', 'A', 'M', 'J'];
                if (value.toInt() >= 0 && value.toInt() < months.length) {
                  return Text(
                    months[value.toInt()],
                    style: const TextStyle(fontSize: 10),
                  );
                }
                return const Text('');
              },
              reservedSize: 22,
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              interval: 5,
              getTitlesWidget: (value, meta) {
                return Text(
                  value.toInt().toString(),
                  style: const TextStyle(fontSize: 9),
                );
              },
            ),
          ),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        gridData: FlGridData(
          show: true,
          horizontalInterval: 5,
          getDrawingHorizontalLine: (value) => FlLine(
            color: Colors.grey.shade200,
            strokeWidth: 1,
          ),
        ),
        borderData: FlBorderData(show: false),
        barGroups: [
          _makeBarData(0, 12, const Color(0xFF6366F1)),
          _makeBarData(1, 16, const Color(0xFF6366F1)),
          _makeBarData(2, 10, const Color(0xFF6366F1)),
          _makeBarData(3, 18, const Color(0xFF6366F1)),
          _makeBarData(4, 14, const Color(0xFF6366F1)),
          _makeBarData(5, 20, const Color(0xFF26A69A)),
        ],
      ),
    );
  }

  BarChartGroupData _makeBarData(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: color,
          width: 16,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }
}

// --- RISK COVERAGE CHART (Bubbles) ---
class RiskCoverageChart extends StatelessWidget {
  const RiskCoverageChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Purple Bubble (COSCO)
              Positioned(left: 55, top: 20, child: _bubble("37.5", const Color(0xFF9147FF), 60)),
              // Blue Bubble (SITC)
              Positioned(bottom: 70, right: 150, child: _bubble("4.17", const Color(0xFF1E88E5), 45)),
              // Orange Bubble (MSK)
              Positioned(right: 190, top: 0, child: _bubble("58.3", const Color(0xFFFF7043), 75)),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _bar("High", 0.58, const Color(0xFFFF7043), "58.33%"),
        _bar("Medium", 0.37, const Color(0xFF9147FF), "37.5%"),
        _bar("Low", 0.04, const Color(0xFF1E88E5), "4.17%"),
      ],
    );
  }

  Widget _bubble(String val, Color color, double size) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color, boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 8)]),
      alignment: Alignment.center,
      child: Text(val, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
    );
  }

  Widget _bar(String label, double val, Color color, String perc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
            Text(perc, style: const TextStyle(fontSize: 9, color: Colors.grey)),
          ]),
          LinearProgressIndicator(value: val, backgroundColor: color.withOpacity(0.1), color: color, minHeight: 4, borderRadius: BorderRadius.circular(4)),
        ],
      ),
    );
  }
}