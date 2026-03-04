import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CPADashboardPage extends StatefulWidget {
  const CPADashboardPage({super.key});

  @override
  State<CPADashboardPage> createState() => _CPADashboardPageState();
}

class _CPADashboardPageState extends State<CPADashboardPage> {
  // Theme Colors (from AnalyticsPage)
  final Color primaryBlue = const Color(0xFF1976D2);
  final Color primaryTeal = const Color(0xFF26A69A);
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

  // Extracted AI Bot Dialog Method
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
    final double width = MediaQuery.of(context).size.width;
    final bool isDesktop = width > 1000;
    final bool isTablet = width <= 1000 && width > 600;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FA),

      // Added Floating Action Button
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
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // --- HEADER TITLE ---
            const Center(
              child: Padding(
                padding: EdgeInsets.only(bottom: 20),
                child: Text(
                  'SQA UNIFIED Dashboard',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A3B5D),
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            ),

            // --- TOP ROW: KPI SUMMARY & LOGOS ---
            _buildTopHeroSection(isDesktop, isTablet),
            const SizedBox(height: 16),

            // --- MIDDLE ROW: TOOL STATUS BAR ---
            _buildToolIntegrationBar(),
            const SizedBox(height: 16),

            // --- MAIN GRID: DETAILED TOOL CARDS ---
            _buildDetailedGrid(width),
            const SizedBox(height: 16),

            // --- BOTTOM BAR: MINI STATS ---
            _buildBottomSummaryBar(width),
            const SizedBox(height: 80), // Prevent FAB overlap
          ],
        ),
      ),
    );
  }

  // 1. Hero Section (Compliance Score + 5 KPI Cards)
  Widget _buildTopHeroSection(bool isDesktop, bool isTablet) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            // Main Score Card
            _buildBaseCard(
              width: isDesktop ? 220 : (isTablet ? 300 : double.infinity),
              height: 140,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _CircularProgress(
                    value: 0.92,
                    label: "92%",
                    color: Colors.green.shade400,
                    size: 70,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "CSA Compliance Score %",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            // Small KPI Cards
            _kpiCard("5", "Validated Applications", null, false),
            _kpiCard("91%", "Requirements Traceability", "2%", true),
            _kpiCard("93%", "Validation Evidence", "1%", true),
            _kpiCard(
              "95%",
              "Test Execution rate",
              "3%",
              false,
              isDown: true,
            ),
            _kpiCard("95%", "Test Coverage Score%", "3%", false, isDown: true),
          ],
        );
      },
    );
  }

  Widget _kpiCard(
      String value,
      String title,
      String? trend,
      bool isUp, {
        bool isDown = false,
      }) {
    return _buildBaseCard(
      width: 170,
      height: 140,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (trend != null) ...[
                  const SizedBox(width: 4),
                  Icon(
                    isUp ? Icons.arrow_upward : Icons.arrow_downward,
                    size: 14,
                    color: isDown ? Colors.red : Colors.green,
                  ),
                  Text(
                    trend,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDown ? Colors.red : Colors.green,
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 2. Integration Logo Row
  Widget _buildToolIntegrationBar() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _toolLogo(Icons.view_kanban, "Jira", Colors.blue),
          _toolLogo(Icons.warning_amber_rounded, "ServiceNow", Colors.red),
          _toolLogo(Icons.description, "Confluence", Colors.blueAccent),
          _toolLogo(Icons.desktop_windows, "qTest", Colors.lightBlue),
          _toolLogo(Icons.waves, "sonarQube", Colors.black87),
        ],
      ),
    );
  }

  // 3. Main Detail Grid
  Widget _buildDetailedGrid(double screenWidth) {
    int crossAxisCount = screenWidth > 1200 ? 5 : (screenWidth > 800 ? 3 : 1);

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: crossAxisCount,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 0.8,
      children: [
        _detailCard(
          "Jira",
          "Requirements Tracea...",
          "91%",
          "Requirements linked to tests",
          "Linked: 1,050 / 1,150",
          Colors.orange,
        ),
        _serviceNowCard(),
        _detailCard(
          "Confluence",
          "Evidence Completeness",
          "93%",
          "Validation evidence complete",
          "Complete: 225 / 240",
          Colors.blue,
        ),
        _qTestCard(),
        _sonarCard(),
      ],
    );
  }

  // 4. Specific Tool Cards
  Widget _detailCard(
      String title,
      String subtitle,
      String percent,
      String desc,
      String subDesc,
      Color iconColor,
      ) {
    return _buildBaseCard(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.storage, size: 18, color: iconColor),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
            const Divider(),
            const SizedBox(height: 10),
            _CircularProgress(
              value: 0.9,
              label: percent,
              color: Colors.green,
              size: 60,
            ),
            const SizedBox(height: 10),
            Text(
              desc,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11),
            ),
            Text(
              subDesc,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _serviceNowCard() {
    return _buildBaseCard(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.warning, size: 18, color: Colors.red),
                SizedBox(width: 8),
                Text(
                  "ServiceNow",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const Text(
              "Critical Incident Rate",
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
            const Divider(),
            const Spacer(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _bar(30),
                _bar(45),
                _bar(55),
                const Spacer(),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "3.8%",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text("Jan 10/255", style: TextStyle(fontSize: 9)),
                    Text("Feb 9/280", style: TextStyle(fontSize: 9)),
                  ],
                ),
              ],
            ),
            const Spacer(),
            const Text(
              "Critical incidents as % of total",
              style: TextStyle(fontSize: 10),
            ),
            const Row(
              children: [
                Text("Jan: 10/255", style: TextStyle(fontSize: 9)),
                Spacer(),
                Icon(Icons.arrow_upward, size: 10, color: Colors.green),
                Text("30%", style: TextStyle(fontSize: 9, color: Colors.green)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _qTestCard() {
    return _buildBaseCard(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            const Row(
              children: [
                Icon(Icons.computer, size: 18, color: Colors.blue),
                SizedBox(width: 8),
                Text("qTest", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const Text(
              "Test Execution Success",
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
            const Divider(),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(child: Container(height: 8, color: Colors.green)),
                const SizedBox(width: 4),
                Expanded(
                  flex: 0,
                  child: Container(height: 8, width: 20, color: Colors.red),
                ),
              ],
            ),
            const Row(
              children: [
                Text("Test results:", style: TextStyle(fontSize: 11)),
                Spacer(),
                Text("95%", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const Row(
              children: [
                Text("Passed: 3,135 / 3,300", style: TextStyle(fontSize: 10)),
              ],
            ),
            const Spacer(),
            const Text(
              "Tests passed out of executed tests",
              style: TextStyle(fontSize: 10, color: Colors.grey),
            ),
            const Text(
              "Complete: 41.35 / 3,300",
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sonarCard() {
    return _buildBaseCard(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            const Row(
              children: [
                Icon(Icons.waves, size: 18, color: Colors.blueGrey),
                SizedBox(width: 8),
                Text(
                  "SonarQube",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const Text(
              "Code Coverage",
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
            const Divider(),
            Container(
              height: 12,
              width: double.infinity,
              color: const Color(0xFF4DB6AC),
            ),
            const SizedBox(height: 10),
            const Row(
              children: [
                Text("Coverage:", style: TextStyle(fontSize: 11)),
                Spacer(),
                Text(
                  "87%",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
            const Text(
              "43,500 / 50,000",
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
            const Spacer(),
            const Text(
              "Code lines covered by tests",
              style: TextStyle(fontSize: 10),
            ),
            const Text(
              "Coverage: 43,500 / 50,000",
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  // 5. Footer Summary Bar
  Widget _buildBottomSummaryBar(double width) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceAround,
        spacing: 20,
        children: [
          _bottomItem(Icons.view_kanban, "Jira", "91%", Colors.blue),
          _bottomItem(Icons.bar_chart, "Service", "3.8%", Colors.orange),
          _bottomItem(
            Icons.description,
            "Confluence",
            "93%",
            Colors.blueAccent,
          ),
          _bottomItem(Icons.computer, "qTest", "95%", Colors.lightBlue),
          _bottomItem(Icons.shield, "Sonar", "87%", Colors.teal),
        ],
      ),
    );
  }

  // Helper UI Components
  Widget _buildBaseCard({Widget? child, double? width, double? height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _toolLogo(IconData icon, String label, Color color) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _bar(double height) => Container(
    margin: const EdgeInsets.symmetric(horizontal: 2),
    width: 15,
    height: height,
    color: Colors.orange.shade300,
  );

  Widget _bottomItem(IconData icon, String label, String val, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 6),
        Text("$label ", style: const TextStyle(fontSize: 14)),
        Text(
          val,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

// Custom Circular Progress Painter for exact match
class _CircularProgress extends StatelessWidget {
  final double value;
  final String label;
  final Color color;
  final double size;
  final double fontSize;

  const _CircularProgress({
    required this.value,
    required this.label,
    required this.color,
    required this.size,
    this.fontSize = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: CircularProgressIndicator(
            value: value,
            strokeWidth: 6,
            backgroundColor: Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
        Text(
          label,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: fontSize),
        ),
      ],
    );
  }
}