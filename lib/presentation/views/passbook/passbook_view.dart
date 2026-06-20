import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_widgets.dart';

class PassbookView extends StatefulWidget {
  const PassbookView({super.key});

  @override
  State<PassbookView> createState() => _PassbookViewState();
}

class _PassbookViewState extends State<PassbookView> {
  String _reportTitle = 'സേവിങ്സ് പാസ് ബുക്ക്';

  final List<Map<String, String>> _transactions = [
    {'date': '01/05/2024', 'amount': '500'},
    {'date': '02/05/2024', 'amount': '500'},
    {'date': '03/05/2024', 'amount': '500'},
    {'date': '04/05/2024', 'amount': '500'},
  ];

  @override
  void initState() {
    super.initState();
    if (Get.arguments != null && Get.arguments['title'] != null) {
      _reportTitle = Get.arguments['title'] as String;
    }
  }

  Future<void> _generateAndSharePdf(bool isShare) async {
    try {
      final pdf = pw.Document();

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.Padding(
              padding: const pw.EdgeInsets.all(32),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Header(
                    level: 0,
                    child: pw.Text('Kudumbashree Accounts Statement', style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
                  ),
                  pw.SizedBox(height: 20),
                  pw.Text('Report: $_reportTitle'),
                  pw.Text('Group: CDS Group'),
                  pw.Text('Date: May 2024'),
                  pw.SizedBox(height: 30),
                  pw.TableHelper.fromTextArray(
                    context: context,
                    data: <List<String>>[
                      <String>['Sl No.', 'Date', 'Amount (INR)'],
                      ..._transactions.asMap().entries.map((entry) {
                        int index = entry.key + 1;
                        var val = entry.value;
                        return [index.toString(), val['date']!, 'Rs. ${val['amount']!}'];
                      }),
                      ['', 'Total', 'Rs. 2,000']
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      );

      final output = await getTemporaryDirectory();
      final file = File('${output.path}/statement.pdf');
      await file.writeAsBytes(await pdf.save());

      if (isShare) {
        await Share.shareXFiles([XFile(file.path)], text: 'Kudumbashree statement');
      } else {
        Get.snackbar(
          'വിജയം',
          'PDF വിജയകരമായി ഡൗൺലോഡ് ചെയ്തു: ${file.path}',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 4),
        );
      }
    } catch (e) {
      Get.snackbar(
        'പിശക്',
        'PDF സൃഷ്ടിക്കാൻ കഴിഞ്ഞില്ല: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveWrapper(
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'passbook'.tr,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontFamily: 'NotoSansMalayalam',
            ),
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Purple Statement Header
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(16),
                            topRight: Radius.circular(16),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _reportTitle,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'NotoSansMalayalam',
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'CDS ഗ്രൂപ്പ്',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                                fontFamily: 'NotoSansMalayalam',
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'മേയ് 2024',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                                fontFamily: 'NotoSansMalayalam',
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Transaction Table Header
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        color: Colors.grey.shade100,
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'തീയതി',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                                fontFamily: 'NotoSansMalayalam',
                              ),
                            ),
                            Text(
                              'തുക',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                                fontFamily: 'NotoSansMalayalam',
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Transactions rows
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _transactions.length,
                        separatorBuilder: (context, index) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final tx = _transactions[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  tx['date']!,
                                  style: const TextStyle(color: AppColors.textPrimary),
                                ),
                                Text(
                                  '₹${tx['amount']!}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      const Divider(height: 1, thickness: 1.5),
                      
                      // Total Row
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'മൊത്തം',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                                fontFamily: 'NotoSansMalayalam',
                              ),
                            ),
                            Text(
                              '₹2,000',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.purple.shade900,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            // Bottom Action buttons
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: SafeArea(
                child: Row(
                  children: [
                    // PDF Download Button
                    Expanded(
                      child: CustomButton(
                        text: 'pdf_download'.tr,
                        onPressed: () => _generateAndSharePdf(false),
                      ),
                    ),
                    const SizedBox(width: 12),
                    
                    // Share icon button
                    InkWell(
                      onTap: () => _generateAndSharePdf(true),
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.primary, width: 1.5),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.share, color: AppColors.primary),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
