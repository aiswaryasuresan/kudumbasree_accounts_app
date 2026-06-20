import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_widgets.dart';
import '../../controllers/controllers.dart';
import '../../../data/models/models.dart';

class AddSavingsView extends StatefulWidget {
  const AddSavingsView({super.key});

  @override
  State<AddSavingsView> createState() => _AddSavingsViewState();
}

class _AddSavingsViewState extends State<AddSavingsView> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _dateController = TextEditingController();
  final _notesController = TextEditingController();
  
  Member? _selectedMember;
  String _paymentMode = 'ക്യാഷ്'; // default Cash in Malayalam

  @override
  void initState() {
    super.initState();
    // Default current date
    _dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
  }

  @override
  void dispose() {
    _amountController.dispose();
    _dateController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ledgerController = Get.find<LedgerController>();
    final dashboardController = Get.find<DashboardController>();
    final members = dashboardController.membersList;

    return ResponsiveWrapper(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'add_savings'.tr,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontFamily: 'NotoSansMalayalam',
            ),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Member Selector Dropdown
                const Text(
                  'അംഗം *',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                    fontFamily: 'NotoSansMalayalam',
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<Member>(
                  value: _selectedMember,
                  hint: const Text('അംഗത്തെ തിരഞ്ഞെടുക്കുക'),
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  ),
                  items: members.map((m) {
                    return DropdownMenuItem<Member>(
                      value: m,
                      child: Text(m.name, style: const TextStyle(fontFamily: 'NotoSansMalayalam')),
                    );
                  }).toList(),
                  onChanged: (val) {
                    setState(() {
                      _selectedMember = val;
                    });
                  },
                  validator: (val) => val == null ? 'അംഗത്തെ തിരഞ്ഞെടുക്കുക' : null,
                ),
                const SizedBox(height: 20),

                // Amount Field
                CustomTextField(
                  label: 'amount_label'.tr,
                  hintText: 'തുക രേഖപ്പെടുത്തുക',
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  prefix: const Padding(
                    padding: EdgeInsets.only(right: 8.0),
                    child: Text('₹', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  validator: (val) {
                    if (val == null || val.isEmpty) return 'തുക ആവശ്യമാണ്';
                    if (double.tryParse(val) == null) return 'കൃത്യമായ സംഖ്യ രേഖപ്പെടുത്തുക';
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Date Picker
                CustomTextField(
                  label: 'date_label'.tr,
                  controller: _dateController,
                  readOnly: true,
                  suffixIcon: Icons.calendar_today,
                  onTap: () async {
                    DateTime? date = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2030),
                    );
                    if (date != null) {
                      setState(() {
                        _dateController.text = DateFormat('dd/MM/yyyy').format(date);
                      });
                    }
                  },
                ),
                const SizedBox(height: 20),

                // Payment Mode Selection Chips
                PaymentModeChips(
                  selectedMode: _paymentMode,
                  onSelected: (mode) {
                    setState(() {
                      _paymentMode = mode;
                    });
                  },
                ),
                const SizedBox(height: 24),

                // Notes Field
                CustomTextField(
                  label: 'notes'.tr,
                  hintText: 'കുറിപ്പ് എഴുതുക',
                  controller: _notesController,
                ),
                const SizedBox(height: 40),

                // Save button
                CustomButton(
                  text: 'save'.tr,
                  onPressed: () {
                    if (_formKey.currentState!.validate() && _selectedMember != null) {
                      double amount = double.parse(_amountController.text);
                      ledgerController.addSavingsRecord(
                        _selectedMember!.id,
                        _selectedMember!.name,
                        amount,
                        _dateController.text,
                        _paymentMode,
                        _notesController.text,
                      );
                      Get.back();
                      Get.snackbar(
                        'വിജയം',
                        'സേവിങ്സ് വിജയകരമായി ചേർത്തു',
                        backgroundColor: Colors.green,
                        colorText: Colors.white,
                        snackPosition: SnackPosition.BOTTOM,
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
