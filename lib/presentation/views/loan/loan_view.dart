import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_widgets.dart';
import '../../controllers/controllers.dart';

class LoanManagerView extends GetView<LoanController> {
  const LoanManagerView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoanController());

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
            'loan_balance'.tr,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontFamily: 'NotoSansMalayalam',
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh, color: AppColors.textPrimary),
              onPressed: () => controller.loadLoans(),
            ),
          ],
        ),
        body: Column(
          children: [
            // Stat Cards Row
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  // Total Loans
                  Expanded(
                    child: Obx(() => _buildStatBox(
                          title: 'total_loan'.tr,
                          value: '₹${controller.totalLoansAmount.value.toStringAsFixed(0)}',
                          bgColor: const Color(0xFFE8EAF6),
                          textColor: const Color(0xFF3F51B5),
                        )),
                  ),
                  const SizedBox(width: 12),
                  // Remaining Balance
                  Expanded(
                    child: Obx(() => _buildStatBox(
                          title: 'remaining_balance'.tr,
                          value: '₹${controller.totalRemainingAmount.value.toStringAsFixed(0)}',
                          bgColor: const Color(0xFFFCE4EC),
                          textColor: const Color(0xFFC2185B),
                        )),
                  ),
                ],
              ),
            ),
            
            // Section Title
            Container(
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: const Text(
                'ലോൺ പട്ടിക',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                  fontFamily: 'NotoSansMalayalam',
                ),
              ),
            ),
            
            // Loans List
            Expanded(
              child: Obx(() {
                if (controller.loansList.isEmpty) {
                  return const Center(
                    child: Text(
                      'ലോണുകൾ ഒന്നും തന്നെ ഇല്ല',
                      style: TextStyle(fontFamily: 'NotoSansMalayalam', color: AppColors.textSecondary),
                    ),
                  );
                }
                
                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: controller.loansList.length,
                  itemBuilder: (context, index) {
                    final loan = controller.loansList[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: ProfileAvatar(name: loan.memberName),
                        title: Text(
                          loan.memberName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                            fontFamily: 'NotoSansMalayalam',
                          ),
                        ),
                        subtitle: Text(
                          'ബാക്കി: ₹${loan.remainingAmount.toStringAsFixed(0)}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.red.shade700,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '₹${loan.loanAmount.toStringAsFixed(0)}',
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.arrow_forward_ios,
                              size: 14,
                              color: AppColors.textSecondary,
                            ),
                          ],
                        ),
                        onTap: () {
                          _showRepayDialog(context, loan);
                        },
                      ),
                    );
                  },
                );
              }),
            ),
            
            // Add Loan Action Area
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: SafeArea(
                child: CustomButton(
                  text: '+ ' + 'new_loan'.tr,
                  onPressed: () => Get.toNamed('/add-loan'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatBox({
    required String title,
    required String value,
    required Color bgColor,
    required Color textColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: textColor.withOpacity(0.8),
              fontFamily: 'NotoSansMalayalam',
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }

  void _showRepayDialog(BuildContext context, dynamic loan) {
    final amountController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('തിരിച്ചടവ് രേഖപ്പെടുത്തുക', style: const TextStyle(fontFamily: 'NotoSansMalayalam')),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('${loan.memberName}യുടെ ലോൺ ബാക്കി: ₹${loan.remainingAmount}', style: const TextStyle(fontFamily: 'NotoSansMalayalam')),
              const SizedBox(height: 16),
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'തിരിച്ചടച്ച തുക',
                  prefixText: '₹',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('ക്ാൻസൽ'),
            ),
            TextButton(
              onPressed: () {
                final double? repAmt = double.tryParse(amountController.text);
                if (repAmt != null && repAmt <= loan.remainingAmount) {
                  controller.repayLoan(loan, repAmt);
                  Navigator.pop(context);
                  Get.snackbar(
                    'വിജയം',
                    'തിരിച്ചടവ് വിജയകരമായി രേഖപ്പെടുത്തി',
                    backgroundColor: Colors.green,
                    colorText: Colors.white,
                  );
                } else {
                  Get.snackbar('തെറ്റ്', 'ശരിയായ തുക നൽകുക');
                }
              },
              child: const Text('സേവ്'),
            ),
          ],
        );
      },
    );
  }
}
