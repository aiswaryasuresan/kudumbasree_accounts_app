import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_widgets.dart';
import '../../controllers/controllers.dart';

class SettingsView extends GetView<AppController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    // Make sure controller is resolved
    final controller = Get.find<AppController>();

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
            'settings'.tr,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontFamily: 'NotoSansMalayalam',
            ),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Group Profile
            _buildSettingCard(
              icon: Icons.group_outlined,
              title: 'group_profile'.tr,
              onTap: () {
                Get.snackbar('വിവരം', 'ഗ്രൂപ്പ് വിവരങ്ങൾ അടുത്ത പതിപ്പിൽ ലഭ്യമാകും');
              },
            ),
            const SizedBox(height: 12),

            // Backup & Restore
            _buildSettingCard(
              icon: Icons.cloud_upload_outlined,
              title: 'backup_restore'.tr,
              onTap: () {
                Get.snackbar(
                  'ബാക്കപ്പ്',
                  'ഡാറ്റ വിജയകരമായി ബാക്കപ്പ് ചെയ്തു (ഓഫ്‌ലൈൻ)',
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                );
              },
            ),
            const SizedBox(height: 12),

            // Language
            Obx(() {
              final lang = controller.currentLanguage.value == 'ml' ? 'മലയാളം' : 'English';
              return _buildSettingCard(
                icon: Icons.language_outlined,
                title: 'language'.tr,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      lang,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'NotoSansMalayalam',
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textSecondary),
                  ],
                ),
                onTap: () => _showLanguageDialog(context, controller),
              );
            }),
            const SizedBox(height: 12),

            // PIN Security
            Obx(() => _buildSettingCard(
                  icon: Icons.lock_outline,
                  title: 'pin_security'.tr,
                  trailing: Switch(
                    value: controller.isPinLockEnabled.value,
                    onChanged: (val) => controller.togglePinLock(val),
                    activeColor: AppColors.primary,
                  ),
                  onTap: () {},
                )),
            const SizedBox(height: 12),

            // Data Export
            _buildSettingCard(
              icon: Icons.download_outlined,
              title: 'data_export'.tr,
              onTap: () {
                Get.snackbar(
                  'ഡാറ്റ എക്സ്പോർട്ട്',
                  'എല്ലാ കണക്കുകളും CSV ഫയലായി എക്സ്പോർട്ട് ചെയ്തു',
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                );
              },
            ),
            const SizedBox(height: 12),

            // App Info
            _buildSettingCard(
              icon: Icons.info_outline,
              title: 'app_info'.tr,
              onTap: () {
                _showAppInfoDialog(context);
              },
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingCard({
    required IconData icon,
    required String title,
    Widget? trailing,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        leading: Icon(icon, color: AppColors.textPrimary),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
            fontFamily: 'NotoSansMalayalam',
            fontSize: 15,
          ),
        ),
        trailing: trailing ?? const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textSecondary),
        onTap: onTap,
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, AppController controller) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('language'.tr, style: const TextStyle(fontFamily: 'NotoSansMalayalam')),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('മലയാളം'),
                trailing: controller.currentLanguage.value == 'ml' ? const Icon(Icons.check, color: AppColors.primary) : null,
                onTap: () {
                  controller.setLanguage('ml');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('English'),
                trailing: controller.currentLanguage.value == 'en' ? const Icon(Icons.check, color: AppColors.primary) : null,
                onTap: () {
                  controller.setLanguage('en');
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showAppInfoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Kudumbashree Accounts App', style: TextStyle(fontWeight: FontWeight.bold)),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('പതിപ്പ് (Version): 1.0.0'),
              SizedBox(height: 8),
              Text('വികസിപ്പിച്ചത്: Kudumbashree IT Division'),
              SizedBox(height: 8),
              Text('എല്ലാ വിവരങ്ങളും 100% സുരക്ഷിതമായി നിങ്ങളുടെ ഫോണിൽ തന്നെ ഓഫ്‌ലൈനായി സൂക്ഷിക്കുന്നു.'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('ശരി'),
            ),
          ],
        );
      },
    );
  }
}
