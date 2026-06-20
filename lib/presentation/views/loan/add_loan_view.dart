import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_widgets.dart';
import '../../controllers/controllers.dart';
import '../../../data/models/models.dart';

class AddLoanView extends StatefulWidget {
  const AddLoanView({super.key});

  @override
  State<AddLoanView> createState() => _AddLoanViewState();
}

class _AddLoanViewState extends State<AddLoanView> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _dateController = TextEditingController();
  final _repayDateController = TextEditingController();
  final _notesController = TextEditingController();
  
  Member? _selectedMember;
  double _interestRate = 12.0; // default 12%

  @override
  void initState() {
    super.initState();
    _dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    // Default repayment date in 6 months
    _repayDateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now().add(const Duration(days: 180)));
  }

  @override
  void dispose() {
    _amountController.dispose();
    _dateController.dispose();
    _repayDateController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loanController = Get.find<LoanController>();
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
            'new_loan'.tr,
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
                // Member Selector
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

                // Amount
                CustomTextField(
                  label: 'ലോൺ തുക *',
                  hintText: 'തുക രേഖപ്പെടുത്തുക',
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  prefix: const Padding(
                    padding: EdgeInsets.only(right: 8.0),
                    child: Text('₹', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  validator: (val) {
                    if (val == null || val.isEmpty) return 'ലോൺ തുക ആവശ്യമാണ്';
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

                // Interest Rate Selector
                const Text(
                  'പലിശ നിരക്ക് (%) *',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                    fontFamily: 'NotoSansMalayalam',
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<double>(
                  value: _interestRate,
                  items: [1.0, 2.0, 5.0, 10.0, 12.0, 15.0].map((rate) {
                    return DropdownMenuItem<double>(
                      value: rate,
                      child: Text('$rate%', style: const TextStyle(fontWeight: FontWeight.w500)),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setState(() {
                        _interestRate = val;
                      });
                    }
                  },
                ),
                const SizedBox(height: 20),

                // Repayment Date Picker
                CustomTextField(
                  label: 'തിരികെ നൽകേണ്ട തീയതി *',
                  controller: _repayDateController,
                  readOnly: true,
                  suffixIcon: Icons.calendar_today,
                  onTap: () async {
                    DateTime? date = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now().add(const Duration(days: 180)),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2035),
                    );
                    if (date != null) {
                      setState(() {
                        _repayDateController.text = DateFormat('dd/MM/yyyy').format(date);
                      });
                    }
                  },
                ),
                const SizedBox(height: 20),

                // Notes Field
                CustomTextField(
                  label: 'notes'.tr,
                  hintText: 'കുറിപ്പ് എഴുതുക',
                  controller: _notesController,
                ),
                const SizedBox(height: 40),

                // Save button
                CustomButton(
                  text: 'new_loan'.tr,
                  onPressed: () {
                    if (_formKey.currentState!.validate() && _selectedMember != null) {
                      double amount = double.parse(_amountController.text);
                      loanController.addLoanRecord(
                        _selectedMember!.id,
                        _selectedMember!.name,
                        amount,
                        _dateController.text,
                        _interestRate,
                        _repayDateController.text,
                        _notesController.text,
                      );
                      Get.back();
                      Get.snackbar(
                        'വിജയം',
                        'ലോൺ വിജയകരമായി ചേർത്തു',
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
