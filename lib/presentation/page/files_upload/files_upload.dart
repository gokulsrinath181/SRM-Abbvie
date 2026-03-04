import 'dart:convert'; // For jsonEncode and utf8.decode
import 'dart:typed_data'; // For Uint8List

import 'package:auto_route/auto_route.dart';
import 'package:csv/csv.dart'; // For CSV parsing
import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../../routes/app_router.dart'; // adjust path as needed

@RoutePage()
class FilesUploadPage extends StatefulWidget {
  const FilesUploadPage({super.key});

  @override
  State<FilesUploadPage> createState() => _FilesUploadPageState();
}

class _FilesUploadPageState extends State<FilesUploadPage> {
  String _jsonOutput = "No file selected yet.";
  bool _isLoading = false;
  // Define the list of sheet names you want to convert
  final List<String> _sheetsToConvert = [
    'List of containers',
    'Warning List 20240329',
    'Table 20240329',
  ];

  Future<void> _pickFile() async {
    setState(() {
      _isLoading = true;
      _jsonOutput = "Processing file...";
    });

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv', 'xls', 'xlsx'],
      withData: true, // Crucial for web, fetches file bytes directly
    );

    if (result != null && result.files.single.name != null) {
      PlatformFile pickedFile = result.files.single;
      String fileExtension =
          pickedFile.extension?.toLowerCase() ??
          ''; // Ensure lowercase for comparison

      String fileContentJson = "Error processing file.";

      if (pickedFile.bytes == null) {
        fileContentJson =
            "Failed to read file bytes. File might be empty or corrupted.";
        setState(() {
          _jsonOutput = fileContentJson;
          _isLoading = false;
        });
        return;
      }

      try {
        if (fileExtension == 'csv') {
          fileContentJson = await _processCsv(pickedFile.bytes!);
        } else if (fileExtension == 'xls' || fileExtension == 'xlsx') {
          fileContentJson = await _processExcel(
            pickedFile.bytes!,
            _sheetsToConvert,
          );
        } else {
          fileContentJson = "Unsupported file type: .$fileExtension";
        }
      } catch (e, st) {
        // Catch the stack trace for better debugging
        fileContentJson = "Error reading or parsing file: $e";
        debugPrint(
          "File processing error: $e\nStack: $st",
        ); // Log error and stack trace
      }

      setState(() {
        _jsonOutput = fileContentJson;
        _isLoading = false;
      });
    } else {
      // User canceled the picker
      setState(() {
        _jsonOutput = "File picking cancelled.";
        _isLoading = false;
      });
    }
  }

  // Processes CSV files from bytes
  Future<String> _processCsv(Uint8List bytes) async {
    final csvString = utf8.decode(bytes);
    final fields = const CsvToListConverter(eol: '\n').convert(csvString);

    if (fields.isEmpty) {
      return jsonEncode({"error": "CSV file is empty or malformed."});
    }

    // Filter out potential empty/null header values and trim whitespace
    List<String> headers = fields[0]
        .where((e) => e != null && e.toString().trim().isNotEmpty)
        .map((e) => e.toString().trim())
        .toList();

    if (headers.isEmpty) {
      return jsonEncode({"error": "CSV file has no valid headers."});
    }

    List<Map<String, dynamic>> jsonData = [];

    for (int i = 1; i < fields.length; i++) {
      // Skip entirely empty rows
      if (fields[i].every(
        (element) => element == null || element.toString().trim().isEmpty,
      )) {
        continue;
      }

      Map<String, dynamic> rowData = {};
      for (int j = 0; j < headers.length && j < fields[i].length; j++) {
        // Here, fields[i][j] should already be a basic type
        rowData[headers[j]] = fields[i][j];
      }
      jsonData.add(rowData);
    }
    // Use JsonEncoder.withIndent for pretty printing the JSON
    return const JsonEncoder.withIndent('  ').convert(jsonData);
  }

  // Processes Excel files from bytes
  Future<String> _processExcel(
    Uint8List bytes,
    List<String> sheetsToConvert,
  ) async {
    var excel = Excel.decodeBytes(bytes); // Decode Excel bytes

    Map<String, List<Map<String, dynamic>>> allSelectedSheetData = {};
    List<String> sheetsProcessed = [];

    for (var table in excel.tables.keys) {
      if (sheetsToConvert.contains(table)) {
        sheetsProcessed.add(table);
        List<Map<String, dynamic>> currentSheetJsonData = [];
        List<List<dynamic>> sheetRows = [];

        for (var row in excel.tables[table]!.rows) {
          // Skip empty rows
          if (row.every(
            (cell) =>
                cell == null ||
                cell.value == null ||
                (cell.value is String && (cell.value as String).trim().isEmpty),
          )) {
            continue;
          }

          List<dynamic> rowValues = [];
          for (var cell in row) {
            rowValues.add(cell?.value);
          }
          sheetRows.add(rowValues);
        }

        if (sheetRows.isEmpty) {
          allSelectedSheetData[table] = [];
          continue;
        }

        // Process headers
        List<dynamic> rawHeaders = sheetRows[0];
        List<String> headers = [];
        Set<String> uniqueHeaders = {};

        for (int k = 0; k < rawHeaders.length; k++) {
          String headerName =
              (rawHeaders[k]?.toString().trim() ?? "Column${k + 1}");

          // Ensure uniqueness
          String originalHeaderName = headerName;
          int counter = 1;
          while (uniqueHeaders.contains(headerName)) {
            headerName = "${originalHeaderName}_$counter";
            counter++;
          }

          uniqueHeaders.add(headerName);
          headers.add(headerName);
        }

        if (headers.isEmpty) {
          debugPrint("Warning: Sheet '$table' has no valid headers.");
          allSelectedSheetData[table] = [];
          continue;
        }

        for (int i = 1; i < sheetRows.length; i++) {
          Map<String, dynamic> rowData = {};
          for (int j = 0; j < headers.length && j < sheetRows[i].length; j++) {
            rowData[headers[j]] = sheetRows[i][j];
          }
          currentSheetJsonData.add(rowData);
        }

        allSelectedSheetData[table] = currentSheetJsonData;
      }
    }

    if (allSelectedSheetData.isEmpty && sheetsProcessed.isNotEmpty) {
      return jsonEncode({
        "message":
            "Selected sheets found, but they are empty or contain no valid data after processing.",
        "processed_sheets": sheetsProcessed,
      });
    } else if (allSelectedSheetData.isEmpty && sheetsProcessed.isEmpty) {
      return jsonEncode({
        "error":
            "No specified sheets found in the Excel file. Please check sheet names.",
        "expected_sheets": sheetsToConvert,
      });
    }

    return const JsonEncoder.withIndent('  ').convert(allSelectedSheetData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'ABBVIE',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),

      body: Center(
        child: Container(
          width: 500,
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 🔹 WEBP Logo
              Image.asset(
                'assets/icons/Abbvie2.webp',
                height: 80,
                fit: BoxFit.contain,
                filterQuality:
                    FilterQuality.high, // optional: keeps edges crisp
              ),

              const SizedBox(height: 24),
              // 🔹 Title Text
              const Text(
                'Upload your files',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B), // Dark blue-gray
                ),
              ),
              const SizedBox(height: 16),

              // 🔹 Upload Button
              ElevatedButton.icon(
                onPressed: _isLoading ? null : _pickFile,
                icon: const Icon(Icons.upload_file),
                label: const Text('Pick Excel or CSV or TSV File'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3B82F6), // blue
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 14,
                  ),
                  textStyle: const TextStyle(fontSize: 16),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // 🔹 Continue Button
              ElevatedButton(
                onPressed: () {
                  context.router.replace(const MainRoute());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E293B),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 14,
                  ),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Continue to Dashboard'),
              ),
            ],
          ),
        ),
      ),
      /*Center(
        child: Container(
          width: 500,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.yellow.shade100,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade300,
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.upload_file, size: 64, color: Colors.blueGrey),
              const SizedBox(height: 16),
              const Text(
                'Upload your files here',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _isLoading
                    ? null
                    : _pickFile, // Disable button while loading
                icon: const Icon(Icons.upload_file),
                label: const Text('Pick Excel or CSV File'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  textStyle: const TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Navigate to dashboard inside MainRoute
                  context.router.replace(const MainRoute());
                },
                child: const Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 12.0,
                  ),
                  child: Text('Continue to Dashboard'),
                ),
              ),
            ],
          ),
        ),
      ),*/
    );
  }
}
