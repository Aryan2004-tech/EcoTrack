import 'dart:io';

import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import '../models/emission_record.dart';

class PDFService {

  static Future<File> generateReport({
    required double emission,
    required double greenScore,
    required List<EmissionRecord> history,
  }) async {

    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {

          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [

              pw.Text(
                "Carbon Footprint Report",
                style: pw.TextStyle(
                  fontSize: 28,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.SizedBox(height: 20),

              pw.Text("Current Emission: ${emission.toStringAsFixed(2)} kg"),

              pw.Text("Green Score: ${greenScore.toStringAsFixed(0)}"),

              pw.SizedBox(height: 20),

              pw.Text(
                "History",
                style: pw.TextStyle(fontSize: 20),
              ),

              pw.SizedBox(height: 10),

              ...history.map(
                    (record) => pw.Text(
                  "${record.date} — ${record.emission.toStringAsFixed(2)} kg",
                ),
              ),

            ],
          );

        },
      ),
    );

    final directory = await getApplicationDocumentsDirectory();

    final file = File("${directory.path}/carbon_report.pdf");

    await file.writeAsBytes(await pdf.save());

    return file;
  }

}