part of '../../page.dart';

class _DemographicsPage extends StatelessWidget {
  const _DemographicsPage();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 31, bottom: 40),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _CircleChart(
                shippingPlan: 10,
                devanProject: 15,
                incomingPlan: 20,
                Inventory: 15,
                boxesconverted: 20,
                storageplaceconversion: 10,
                underoccupation: 10),
            VerticalDivider(color: Palette.lightGrey),
            _BarChart(),
          ],
        ),
      ),
    );
  }
}

class _CircleChart extends StatefulWidget {
  _CircleChart({
    required this.shippingPlan,
    required this.devanProject,
    required this.incomingPlan,
    required this.Inventory,
    required this.boxesconverted,
    required this.storageplaceconversion,
    required this.underoccupation,
  });

  final double devanProject;
  final double shippingPlan;
  final double incomingPlan;
  final double Inventory;
  final double boxesconverted;
  final double storageplaceconversion;
  final double underoccupation;

  @override
  State<_CircleChart> createState() => _CircleChartState();
}

class _CircleChartState extends State<_CircleChart> {
  String selectedDate = '2024-03-29';

  List<PieChartSectionData> generateSections(
    double shippingPlan,
    double devanProject,
    double incomingPlan,
    double Inventory,
    double boxesconverted,
    double storageplaceconversion,
    double underoccupation,
  ) {
    return [
      PieChartSectionData(
        color: Palette.lightBlue,
        value: shippingPlan,
        radius: 20,
        title: '',
      ),
      PieChartSectionData(
        color: Palette.orange,
        value: devanProject,
        radius: 20,
        title: '',
      ),
      PieChartSectionData(
        color: Palette.yellow,
        value: incomingPlan,
        radius: 20,
        title: '',
      ),
      PieChartSectionData(
        color: Palette.purple10,
        value: Inventory,
        radius: 20,
        title: '',
      ),
      PieChartSectionData(
        color: Palette.brandBlue,
        value: boxesconverted,
        radius: 20,
        title: '',
      ),
      PieChartSectionData(
        color: Palette.darkGrey,
        value: storageplaceconversion,
        radius: 20,
        title: '',
      ),
      PieChartSectionData(
        color: Palette.red,
        value: underoccupation,
        radius: 20,
        title: '',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.only(left: 16, right: 16), // reduced padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔽 Date Dropdown
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey.shade400, width: 1),
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedDate,
                  isDense: true,
                  icon: const Icon(Icons.keyboard_arrow_down,
                      color: Colors.black54),
                  dropdownColor: Colors.white,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      setState(() {
                        selectedDate = newValue;
                      });
                    }
                  },
                  items: <String>[
                    '2024-03-29',
                    '2026-01-30',
                    '2026-01-31',
                    '2026-01-01',
                    '2026-01-02',
                    '2026-01-29',
                    '2026-01-30',
                    '2026-01-31',
                    '2026-01-01',
                    '2026-01-02'
                  ].map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ),
            ),

            const SizedBox(height: 8),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 160,
                    height: 160,
                    child: Stack(
                      alignment: Alignment.center,
                      children: <Widget>[
                        PieChart(
                          PieChartData(
                            startDegreeOffset: 270,
                            sectionsSpace: 0,
                            centerSpaceRadius: 60,
                            sections: generateSections(
                                widget.shippingPlan,
                                widget.devanProject,
                                widget.incomingPlan,
                                widget.Inventory,
                                widget.boxesconverted,
                                widget.storageplaceconversion,
                                widget.underoccupation),
                          ),
                        ),
                        const Text(
                          'Part No\n1333138X',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Palette.darkBlue,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 24), // spacing between chart and legend
                  SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        _CircleChartBottomInfo(
                          text: 'Shipping plan',
                          color: Palette.lightBlue,
                          totalPercent: widget.shippingPlan,
                          //growthPercent: ,
                        ),
                        const SizedBox(height: 5),
                        _CircleChartBottomInfo(
                          text: 'Devan Project',
                          color: Palette.orange,
                          totalPercent: widget.devanProject,
                          //growthPercent: 10.9,
                          //haveIncreased: false,
                        ),
                        const SizedBox(height: 5),
                        _CircleChartBottomInfo(
                          text: 'Incoming plan',
                          color: Palette.yellow,
                          totalPercent: widget.incomingPlan,
                          //growthPercent: 7.9,
                          //haveIncreased: false,
                        ),
                        const SizedBox(height: 5),
                        _CircleChartBottomInfo(
                          text: 'Inventory',
                          color: Palette.purple10,
                          totalPercent: widget.Inventory,
                          //growthPercent: 7.9,
                          //haveIncreased: false,
                        ),
                        const SizedBox(height: 5),
                        _CircleChartBottomInfo(
                          text: 'Box Converted',
                          color: Palette.brandBlue,
                          totalPercent: widget.boxesconverted,
                          //growthPercent: 7.9,
                          //haveIncreased: false,
                        ),
                        const SizedBox(height: 5),
                        _CircleChartBottomInfo(
                          text: 'Storage Place',
                          color: Palette.darkGrey,
                          totalPercent: widget.storageplaceconversion,
                          //growthPercent: 7.9,
                          //haveIncreased: false,
                        ),
                        const SizedBox(height: 5),
                        _CircleChartBottomInfo(
                          text: 'UnderOccupa Storage',
                          color: Palette.red,
                          totalPercent: widget.underoccupation,
                          //growthPercent: 7.9,
                          //haveIncreased: false,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        )

        /*Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(
            width: 160,
            height: 160,
            child: Stack(
              alignment: Alignment.center,
              children: <Widget>[
                PieChart(
                  PieChartData(
                    startDegreeOffset: 270,
                    sectionsSpace: 0,
                    centerSpaceRadius: 60,
                    sections: generateSections(
                        shippingPlan, devanProject, incomingPlan, Inventory),
                  ),
                ),
                const Text(
                  'Part No \n1333138X',
                  style: TextStyles.myriadProSemiBold16DarkBlue,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              _CircleChartBottomInfo(
                text: 'Shipping plan',
                color: Palette.lightBlue,
                totalPercent: shippingPlan,
                growthPercent: 3.9,
              ),
              const SizedBox(width: 30),
              _CircleChartBottomInfo(
                text: 'Devan Project',
                color: Palette.orange,
                totalPercent: devanProject,
                growthPercent: 10.9,
                haveIncreased: false,
              ),
              const SizedBox(width: 30),
              _CircleChartBottomInfo(
                text: 'Incoming plan',
                color: Palette.yellow,
                totalPercent: incomingPlan,
                growthPercent: 7.9,
                haveIncreased: false,
              ),
            ],
          ),
        ],
      ),*/
        );
  }
}

class _CircleChartBottomInfo extends StatelessWidget {
  const _CircleChartBottomInfo({
    required this.text,
    required this.color,
    //required this.growthPercent,
    required this.totalPercent,
    //this.haveIncreased = true,
  });

  final String text;
  final Color color;
  final double totalPercent;
  //final double growthPercent;
  //final bool haveIncreased;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            CircleAvatar(backgroundColor: color, radius: 5),
            const SizedBox(width: 8),
            Text(
              text,
              style: TextStyles.myriadProRegular13DarkBlue,
            ),
          ],
        ),
        Row(
          children: <Widget>[
            const SizedBox(width: 20),
            Text(
              '$totalPercent%',
              style: TextStyles.myriadProSemiBold16DarkBlue,
            ),
            /*Icon(
              haveIncreased ? Icons.arrow_drop_up : Icons.arrow_drop_down,
              size: 20,
              color: haveIncreased ? Palette.green : Palette.red,
            ),*/
            /*Text(
              '$growthPercent%',
              style: haveIncreased
                  ? TextStyles.myriadProSemiBold12Green
                  : TextStyles.myriadProSemiBold12Red,
            ),*/
          ],
        ),
      ],
    );
  }
}

class _BarChart extends StatelessWidget {
  const _BarChart();

  BarSeries<UsersAgeData, String> _createBarSeries(
    List<UsersAgeData> dataSource,
  ) {
    return BarSeries<UsersAgeData, String>(
      spacing: 0.25,
      width: 0.9,
      trackBorderWidth: 0,
      borderRadius: const BorderRadius.only(
        topRight: Radius.circular(4),
        bottomRight: Radius.circular(4),
      ),
      enableTooltip: false,
      dataSource: dataSource,
      xValueMapper: (UsersAgeData data, _) => data.age,
      yValueMapper: (UsersAgeData data, _) => data.percent,
      dataLabelSettings: DataLabelSettings(
        isVisible: true,
        labelAlignment: ChartDataLabelAlignment.outer,
        labelPosition: ChartDataLabelPosition.outside,
        textStyle: TextStyle(
          fontSize: 10,
          color: Palette.darkBlue.withOpacity(0.7),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.only(left: 24, right: 16), // reduced right padding
      child: SizedBox(
        width: 300, // added width constraint to prevent overflow
        child: SfCartesianChart(
          margin: EdgeInsets.zero,
          plotAreaBorderWidth: 0,
          title: const ChartTitle(
            text: 'Missing Warnings',
            textStyle: TextStyles.myriadProSemiBold14DarkBlue,
            alignment: ChartAlignment.near,
          ),
          primaryXAxis: CategoryAxis(
            axisLabelFormatter: (AxisLabelRenderDetails details) {
              return ChartAxisLabel(
                details.text,
                TextStyles.myriadProRegular13DarkBlue.copyWith(
                  color: Palette.darkBlue.withOpacity(0.6),
                  fontSize: 12.8,
                ),
              );
            },
            axisLine: const AxisLine(width: 0),
            majorTickLines: const MajorTickLines(size: 0),
            majorGridLines: const MajorGridLines(width: 0),
            isVisible: true,
          ),
          primaryYAxis: NumericAxis(
            axisLabelFormatter: (AxisLabelRenderDetails details) {
              return ChartAxisLabel(
                '${details.text}%',
                TextStyles.myriadProRegular13DarkBlue.copyWith(
                  fontSize: 12.8,
                ),
              );
            },
            axisLine: const AxisLine(width: 0),
            majorTickLines: const MajorTickLines(size: 0, width: 0),
            majorGridLines: const MajorGridLines(
              width: 0.5,
              color: Palette.lightGrey,
            ),
            minorTickLines: const MinorTickLines(size: 0, width: 0),
            minorGridLines: const MinorGridLines(width: 0),
            maximum: 15,
          ),
          palette: const <Color>[
            Palette.orange,
            Palette.lightBlue,
          ],
          series: <CartesianSeries>[
            _createBarSeries(femaleData),
            _createBarSeries(maleData),
          ],
          tooltipBehavior: TooltipBehavior(enable: true),
        ),
      ),
    );
  }
}
