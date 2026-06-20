import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_widgets.dart';
import '../../../data/models/models.dart';

class MemberDetailsView extends StatelessWidget {
  const MemberDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    // Expecting Member object in arguments
    final Member member = Get.arguments as Member? ??
        Member(
          id: 'KSHG-105',
          name: 'ബീന',
          phone: '98765 43210',
          joinDate: '12/01/2023',
          address: 'കൊല്ലം, കേരളം',
          group: 'CDS ഗ്രൂപ്പ്',
        );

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
            'member_details'.tr,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontFamily: 'NotoSansMalayalam',
            ),
          ),
        ),
        body: Column(
          children: [
            // Profile Header Card
            Container(
              color: Colors.white,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 16),
              child: Column(
                children: [
                  ProfileAvatar(name: member.name, size: 80),
                  const SizedBox(height: 16),
                  Text(
                    member.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                      fontFamily: 'NotoSansMalayalam',
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    member.phone,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Metadata List
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildDetailRow('joined_date'.tr, member.joinDate),
                  _buildDetailRow('mobile'.tr, member.phone),
                  _buildDetailRow('address'.tr, member.address),
                  _buildDetailRow('group'.tr, member.group),
                  _buildDetailRow('id'.tr, member.id),
                ],
              ),
            ),

            // Edit Button
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: SafeArea(
                child: CustomButton(
                  text: 'edit'.tr,
                  onPressed: () {
                    // Show coming soon or simulation
                    Get.snackbar(
                      'വിവരം',
                      'എഡിറ്റ് ചെയ്യാനുള്ള സൗകര്യം അടുത്ത പതിപ്പിൽ ലഭ്യമാകും',
                      backgroundColor: AppColors.primary,
                      colorText: Colors.white,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
              fontSize: 14,
              fontFamily: 'NotoSansMalayalam',
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
              fontSize: 14,
              fontFamily: 'NotoSansMalayalam',
            ),
          ),
        ],
      ),
    );
  }
}
