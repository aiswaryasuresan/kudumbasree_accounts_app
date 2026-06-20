import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_theme.dart';
import 'custom_widgets.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          // Drawer Header
          Container(
            padding: const EdgeInsets.fromLTRB(16, 60, 16, 24),
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 192, 196, 223),
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(32),
              ),
            ),
            child: Row(
              children: [
                const ProfileAvatar(name: 'CDS ഗ്രൂപ്പ്', size: 60),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'hello_cds'.tr,
                        style: const TextStyle(
                          color: AppColors.textMain,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'NotoSansMalayalam',
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'admin'.tr,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'NotoSansMalayalam',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Drawer Menu List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              children: [
                _drawerItem(
                  icon: Icons.dashboard_outlined,
                  activeIcon: Icons.dashboard,
                  title: 'home'.tr,
                  route: '/dashboard',
                ),
                _drawerItem(
                  icon: Icons.account_balance_wallet_outlined,
                  activeIcon: Icons.account_balance_wallet,
                  title: 'ledger'.tr,
                  route: '/ledger',
                ),
                _drawerItem(
                  icon: Icons.monetization_on_outlined,
                  activeIcon: Icons.monetization_on,
                  title: 'loan_balance'.tr,
                  route: '/loans',
                ),
                _drawerItem(
                  icon: Icons.calendar_today_outlined,
                  activeIcon: Icons.calendar_today,
                  title: 'attendance_register'.tr,
                  route: '/attendance',
                ),
                _drawerItem(
                  icon: Icons.analytics_outlined,
                  activeIcon: Icons.analytics,
                  title: 'reports'.tr,
                  route: '/reports',
                ),
                _drawerItem(
                  icon: Icons.notifications_none_outlined,
                  activeIcon: Icons.notifications,
                  title: 'reminders'.tr,
                  route: '/reminders',
                ),
                _drawerItem(
                  icon: Icons.people_outline,
                  activeIcon: Icons.people,
                  title: 'members'.tr,
                  route: '/dashboard', // redirects/triggers members list section
                  arguments: {'tab': 'members'},
                ),
                _drawerItem(
                  icon: Icons.settings_outlined,
                  activeIcon: Icons.settings,
                  title: 'settings'.tr,
                  route: '/settings',
                ),                       
            // Logout
            Card(
              child: ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: Text(
                  'logout'.tr,
                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'NotoSansMalayalam',
                  ),
                ),
                onTap: () {
                  // Direct to onboarding as logout simulation
                  Get.offAllNamed('/onboarding');
                },
              ),
            ),
              ],
            ),
          ),
          
          // Footer
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'v1.0.0 (Offline)',
              style: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerItem({
    required IconData icon,
    required IconData activeIcon,
    required String title,
    required String route,
    dynamic arguments,
  }) {
    final currentRoute = Get.currentRoute;
    final isSelected = currentRoute == route;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primaryLight : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(
          isSelected ? activeIcon : icon,
          color: isSelected ? AppColors.primary : AppColors.textPrimary,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected ? AppColors.primary : AppColors.textPrimary,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 15,
            fontFamily: 'NotoSansMalayalam',
          ),
        ),
        onTap: () {
          Get.back(); // close drawer
          if (route == '/dashboard' && arguments != null) {
            // Special navigation if needed
            Get.offAllNamed(route, arguments: arguments);
          } else if (route != currentRoute) {
            Get.offAllNamed(route);
          }
        },
      ),
    );
  }
}
