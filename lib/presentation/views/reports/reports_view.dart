import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_widgets.dart';

class ReportsView extends StatelessWidget {
  const ReportsView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> reports = [
      {'title': 'annual_report'.tr, 'icon': Icons.calendar_today_outlined},
      {'title': 'monthly_report'.tr, 'icon': Icons.calendar_month_outlined},
      {'title': 'savings_report'.tr, 'icon': Icons.savings_outlined},
      {'title': 'loan_report'.tr, 'icon': Icons.monetization_on_outlined},
      {'title': 'attendance_report'.tr, 'icon': Icons.how_to_reg_outlined},
      {'title': 'general_report'.tr, 'icon': Icons.bar_chart_outlined},
    ];

    return ResponsiveWrapper(
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
            onPressed: () => Get.offAllNamed('/dashboard'),
          ),
          title: Text(
            'reports'.tr,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontFamily: 'NotoSansMalayalam',
            ),
          ),
        ),
        body: Column(
          children: [
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: reports.length,
                itemBuilder: (context, index) {
                  final report = reports[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          report['icon'] as IconData,
                          color: AppColors.primary,
                        ),
                      ),
                      title: Text(
                        report['title'] as String,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                          fontFamily: 'NotoSansMalayalam',
                        ),
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                        color: AppColors.textSecondary,
                      ),
                      onTap: () {
                        // Open passbook view (PDF simulation) for this report
                        Get.toNamed('/passbook', arguments: {'title': report['title']});
                      },
                    ),
                  );
                },
              ),
            ),
            
            // Bottom Save PDF Button
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: SafeArea(
                child: CustomButton(
                  text: 'save_as_pdf'.tr,
                  icon: Icons.picture_as_pdf,
                  onPressed: () {
                    Get.toNamed('/passbook', arguments: {'title': 'general_report'.tr});
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
