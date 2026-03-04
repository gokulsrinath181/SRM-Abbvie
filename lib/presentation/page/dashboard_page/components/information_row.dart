part of '../page.dart';

class _InformationRow extends StatefulWidget {
  const _InformationRow();

  @override
  State<_InformationRow> createState() => _InformationRowState();
}

class _InformationRowState extends State<_InformationRow> {
  int? totalContainers;
  double totalVolume = 0;
  double positiveVolume = 0;
  double negativeVolume = 0;
  int? totalVolumeInt;

  int? totalShippingPlan;
  int totalDevanProject = 0;
  int totalIncomingPlan = 0;
  int totalInventory = 0;
  int totalBoxesConverted = 0;
  int totalStoragePlaceConversion = 0;
  double totalOverOccupationPositive = 0;
  double totalOverOccupationNegative = 0;

  @override
  void initState() {
    super.initState();
    // Schedule async calls after the first frame to ensure context is ready
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadAndCountContainers();
      calculateVolumes();
      loadShippingPlanTotal();
    });
  }

  Future<void> loadAndCountContainers() async {
    try {
      // Load JSON string from asset
      final String jsonString = await rootBundle.loadString(
        'assets/json/container.json',
      );
      final List<dynamic> jsonData = jsonDecode(jsonString);

      // Total number of containers
      setState(() {
        totalContainers = jsonData.length;
        print('Total number of containers: $totalContainers');
      });
    } catch (e, stackTrace) {
      print('Error loading container.json: $e');
      print('Stack trace: $stackTrace');
    }
  }

  Future<void> calculateVolumes() async {
    try {
      // Load JSON from assets
      final String jsonString = await rootBundle.loadString(
        'assets/json/missing_data.json',
      );
      final List<dynamic> jsonData = jsonDecode(jsonString);

      double total = 0.0;
      double positive = 0.0;
      double negative = 0.0;

      // Iterate through each part
      for (var part in jsonData) {
        // Check each volume field (volume 1 to volume 10)
        for (int i = 1; i <= 10; i++) {
          final volumeKey = 'volume $i';
          final volume = part[volumeKey];
          if (volume != null && volume is num) {
            double volumeValue = volume.toDouble();
            total += volumeValue;
            if (volumeValue > 0) {
              positive += volumeValue;
            } else if (volumeValue < 0) {
              negative += volumeValue;
            }
          }
        }
      }

      setState(() {
        totalVolume = total;
        positiveVolume = positive;
        negativeVolume = negative;
        totalVolumeInt = totalVolume.truncate();
        print('Total Volume: $totalVolumeInt');
        print('Positive Volume: $positiveVolume');
        print('Negative Volume: $negativeVolume');
      });
    } catch (e, stackTrace) {
      print('Error loading or processing missing_data.json: $e');
      print('Stack trace: $stackTrace');
      setState(() {
        totalVolumeInt = 0; // Fallback to 0 on error
      });
    }
  }

  Future<void> loadShippingPlanTotal() async {
    try {
      final String jsonString = await rootBundle.loadString(
        'assets/json/table_Data.json',
      );
      final Map<String, dynamic> jsonData = jsonDecode(jsonString);

      int shippingTotal = 0;
      int devanTotal = 0;
      int incomingTotal = 0;
      int inventoryTotal = 0;
      int boxesConvertedTotal = 0;
      int storageConversionTotal = 0;
      double overOccupationPositive = 0;
      double overOccupationNegative = 0;

      jsonData.forEach((key, value) {
        if (value is Map<String, dynamic>) {
          value.forEach((date, data) {
            if (data is Map<String, dynamic>) {
              final shipping = data['Shipping plan'];
              final devan = data['Devan Project'];
              final incoming = data['Incoming plan'];
              final inventory = data['Inventory'];
              final boxes = data['Number of boxes converted'];
              final storage = data['Storage place conversion'];
              final overOcc =
              data['Over- or under-occupation of storage space'];

              if (shipping is num) shippingTotal += shipping.toInt();
              if (devan is num) devanTotal += devan.toInt();
              if (incoming is num) incomingTotal += incoming.toInt();
              if (inventory is num) inventoryTotal += inventory.toInt();
              if (boxes is num) boxesConvertedTotal += boxes.toInt();
              if (storage is num) storageConversionTotal += storage.toInt();
              if (overOcc is num) {
                if (overOcc >= 0) {
                  overOccupationPositive += overOcc.toDouble();
                } else {
                  overOccupationNegative += overOcc.toDouble();
                }
              }
            }
          });
        }
      });

      setState(() {
        totalShippingPlan = shippingTotal;
        totalDevanProject = devanTotal;
        totalIncomingPlan = incomingTotal;
        totalInventory = inventoryTotal;
        totalBoxesConverted = boxesConvertedTotal;
        totalStoragePlaceConversion = storageConversionTotal;
        totalOverOccupationPositive = overOccupationPositive;
        totalOverOccupationNegative = overOccupationNegative;
      });
    } catch (e, stackTrace) {
      print('Error loading table_Data.json: $e');
      print('Stack trace: $stackTrace');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 22,
      runSpacing: 22,
      children: <Widget>[
        _InformationBox(
          icon: ProjectAssets.icons.rocketOrange.svg(),
          backgroundColor: Palette.orange.withOpacity(0.1),
          number: totalContainers?.toInt() ?? 0,
          haveIncreased: true,
          percent: 3.9,
          text: 'RDET Coverage',
        ),
        _InformationBox(
          icon: ProjectAssets.icons.speedometerYellow.svg(),
          backgroundColor: Palette.yellow.withOpacity(0.2),
          number: totalVolumeInt?.toInt() ?? 0,
          showPercent: false,
          haveIncreased: totalVolumeInt != null && totalVolumeInt! > 0,
          percent: 3.9,
          text: 'Traceability Coverage',
        ),
        _InformationBox(
          icon: ProjectAssets.icons.speedometerYellow.svg(),
          backgroundColor: Palette.yellow.withOpacity(0.2),
          number: positiveVolume?.toInt() ?? 0,
          showPercent: false,
          haveIncreased: totalVolumeInt != null && positiveVolume! > 0,
          percent: 3.9,
          text: 'Validation Completion',
        ),
        _InformationBox(
          icon: ProjectAssets.icons.speedometerYellow.svg(),
          backgroundColor: Palette.yellow.withOpacity(0.2),
          number: negativeVolume.toInt() ?? 0,
          showPercent: false,
          haveIncreased: negativeVolume != null && negativeVolume! > 0,
          percent: 3.9,
          text: 'Critical Defect Detection',
        ),
        /* _InformationBox(
          icon: ProjectAssets.icons.chartPurple.svg(),
          backgroundColor: Palette.lightPurple.withOpacity(0.8),
          number: totalShippingPlan?.toInt() ?? 0,
          haveIncreased: true,
          percent: 3.9,
          text: 'Total Shipping Plan',
        ),*/
        /*_InformationBox(
          icon: ProjectAssets.icons.newUserBlue.svg(),
          backgroundColor: Palette.lightBlue.withOpacity(0.1),
          number: totalDevanProject.toInt(),
          haveIncreased: false,
          percent: 3.9,
          text: 'Total Devan Project',
        ),
        _InformationBox(
          icon: ProjectAssets.icons.speedometerYellow.svg(),
          backgroundColor: Palette.yellow.withOpacity(0.2),
          number: totalIncomingPlan.toInt(),
          showPercent: false,
          haveIncreased: true,
          percent: 3.9,
          text: 'Total Incoming Plan',
        ),
        _InformationBox(
          icon: ProjectAssets.icons.chartPurple.svg(),
          backgroundColor: Palette.lightPurple.withOpacity(0.8),
          number: totalInventory.toInt(),
          haveIncreased: true,
          percent: 3.9,
          text: 'Total Inventory',
        ),*/
        // _InformationBox(
        //   icon: ProjectAssets.icons.newUserBlue.svg(),
        //   backgroundColor: Palette.lightBlue.withOpacity(0.1),
        //   number: totalBoxesConverted.toInt(),
        //   haveIncreased: true,
        //   percent: 3.9,
        //   text: 'No of boxes converted',
        // ),
        // _InformationBox(
        //   icon: ProjectAssets.icons.speedometerYellow.svg(),
        //   backgroundColor: Palette.yellow.withOpacity(0.2),
        //   number: totalOverOccupationPositive.toInt(),
        //   showPercent: false,
        //   haveIncreased: true,
        //   percent: 8.9,
        //   text: 'Over Occupation',
        // ),
      ],
    );
  }
}

