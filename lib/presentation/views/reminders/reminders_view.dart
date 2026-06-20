import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_widgets.dart';
import '../../controllers/controllers.dart';

class RemindersView extends GetView<RemindersController> {
  const RemindersView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RemindersController());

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
            'reminders'.tr,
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
              child: Obx(() {
                if (controller.remindersList.isEmpty) {
                  return const Center(
                    child: Text(
                      'ഓർമ്മപ്പെടുത്തലുകൾ ഒന്നും തന്നെ ഇല്ല',
                      style: TextStyle(fontFamily: 'NotoSansMalayalam', color: AppColors.textSecondary),
                    ),
                  );
                }
                
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: controller.remindersList.length,
                  itemBuilder: (context, index) {
                    final reminder = controller.remindersList[index];
                    
                    // Choose icon and color based on reminder type
                    IconData icon = Icons.notifications;
                    Color color = Colors.orange;
                    if (reminder.type == 'loanRepayment') {
                      icon = Icons.monetization_on;
                      color = Colors.pink;
                    } else if (reminder.type == 'meeting') {
                      icon = Icons.groups;
                      color = Colors.teal;
                    } else if (reminder.type == 'bankDeposit') {
                      icon = Icons.account_balance;
                      color = Colors.blue;
                    }

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(icon, color: color),
                        ),
                        title: Text(
                          reminder.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                            fontFamily: 'NotoSansMalayalam',
                          ),
                        ),
                        subtitle: Text(
                          reminder.description,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                            fontFamily: 'NotoSansMalayalam',
                          ),
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              reminder.date,
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey.shade600,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            if (reminder.amount > 0) ...[
                              const SizedBox(height: 4),
                              Text(
                                '₹${reminder.amount.toStringAsFixed(0)}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
            
            // Add Reminder Button
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: SafeArea(
                child: CustomButton(
                  text: '+ ' + 'add_reminder'.tr,
                  onPressed: () => _showAddReminderDialog(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddReminderDialog(BuildContext context) {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    final amountController = TextEditingController();
    final dateController = TextEditingController();
    String type = 'meeting'; // default
    
    dateController.text = DateFormat('dd MMM yyyy').format(DateTime.now());

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('പുതിയ റിമൈൻഡർ ചേർക്കുക', style: TextStyle(fontFamily: 'NotoSansMalayalam', fontSize: 18, fontWeight: FontWeight.bold)),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(labelText: 'ശീർഷകം (Title)'),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: descController,
                      decoration: const InputDecoration(labelText: 'വിവരണം (Description)'),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: amountController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'തുക (Amount) - ഓപ്ഷണൽ', prefixText: '₹'),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: dateController,
                      readOnly: true,
                      decoration: const InputDecoration(labelText: 'തീയതി (Date)', suffixIcon: Icon(Icons.calendar_today)),
                      onTap: () async {
                        DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime.now(),
                          lastDate: DateTime(2030),
                        );
                        if (picked != null) {
                          setState(() {
                            dateController.text = DateFormat('dd MMM yyyy').format(picked);
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('തരം (Type):', style: TextStyle(fontWeight: FontWeight.bold)),
                        DropdownButton<String>(
                          value: type,
                          items: const [
                            DropdownMenuItem(value: 'meeting', child: Text('മീറ്റിംഗ്')),
                            DropdownMenuItem(value: 'loanRepayment', child: Text('ലോൺ തിരിച്ചടവ്')),
                            DropdownMenuItem(value: 'bankDeposit', child: Text('ബാങ്ക് നിക്ഷേപം')),
                          ],
                          onChanged: (val) {
                            if (val != null) {
                              setState(() {
                                type = val;
                              });
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('ക്ാൻസൽ'),
                ),
                TextButton(
                  onPressed: () {
                    if (titleController.text.isNotEmpty && descController.text.isNotEmpty) {
                      double amt = double.tryParse(amountController.text) ?? 0.0;
                      Get.find<RemindersController>().addReminderRecord(
                        titleController.text,
                        'CDS ഗ്രൂപ്പ്',
                        type,
                        amt,
                        dateController.text,
                        descController.text,
                      );
                      Navigator.pop(context);
                      Get.snackbar(
                        'വിജയം',
                        'ഓർമ്മപ്പെടുത്തൽ വിജയകരമായി ചേർത്തു',
                        backgroundColor: Colors.green,
                        colorText: Colors.white,
                      );
                    } else {
                      Get.snackbar('പിശക്', 'ശീർഷകവും വിവരണവും ആവശ്യമാണ്');
                    }
                  },
                  child: const Text('ചേർക്കുക'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
