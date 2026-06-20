import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_drawer.dart';
import '../../../core/widgets/custom_widgets.dart';
import '../../controllers/controllers.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    // Make sure controller is initialized
    final controller = Get.put(DashboardController());
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

    // Listen to potential drawer route arguments to show members list right away
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (Get.arguments != null && Get.arguments['tab'] == 'members') {
        _showMembersListBottomSheet(context);
        Get.arguments.clear();
      }
    });

    return ResponsiveWrapper(
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: AppColors.background,
        drawer: const CustomDrawer(),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.menu, color: AppColors.textPrimary),
            onPressed: () => scaffoldKey.currentState?.openDrawer(),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'hello_cds'.tr,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textMain,
                  fontFamily: 'NotoSansMalayalam',
                ),
              ),
              Text(
                'welcome_back'.tr,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary.withOpacity(0.8),
                  fontFamily: 'NotoSansMalayalam',
                ),
              ),
            ],
          ),
          actions: [
            Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.notifications_none, color: AppColors.textPrimary),
                  onPressed: () => Get.toNamed('/reminders'),
                ),
                Positioned(
                  right: 12,
                  top: 12,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            controller.refreshDashboard();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Balance Cards Row
                  Row(
                    children: [
                      Expanded(
                        child: Obx(() => StatCard(
                              title: 'savings'.tr,
                              value: '₹${NumberFormat('#,##,###').format(controller.totalSavings.value)}',
                              color: AppColors.primary,
                              icon: Icons.account_balance_wallet,
                            )),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Obx(() => StatCard(
                              title: 'loan_balance'.tr,
                              value: '₹${NumberFormat('#,##,###').format(controller.remainingLoans.value)}',
                              color: Colors.pink.shade700,
                              icon: Icons.monetization_on,
                            )),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // Quick Actions Grid Title
                  const Text(
                    'ദ്രുത പ്രവർത്തനങ്ങൾ',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                      fontFamily: 'NotoSansMalayalam',
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  // 2x2 Grid of Actions
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 4,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.85,
                    children: [
                      _buildGridItem(
                        icon: Icons.people_alt,
                        color: Colors.purple.shade100,
                        iconColor: Colors.purple.shade700,
                        label: 'members'.tr,
                        onTap: () => _showMembersListBottomSheet(context),
                      ),
                      _buildGridItem(
                        icon: Icons.calendar_month,
                        color: Colors.teal.shade100,
                        iconColor: Colors.teal.shade700,
                        label: 'attendance'.tr,
                        onTap: () => Get.toNamed('/attendance'),
                      ),
                      _buildGridItem(
                        icon: Icons.analytics,
                        color: Colors.orange.shade100,
                        iconColor: Colors.orange.shade700,
                        label: 'reports'.tr,
                        onTap: () => Get.toNamed('/reports'),
                      ),
                      _buildGridItem(
                        icon: Icons.group_work,
                        color: Colors.blue.shade100,
                        iconColor: Colors.blue.shade700,
                        label: 'group_overview'.tr,
                        onTap: () => Get.toNamed('/group-overview'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // Today's Info Section
                  Text(
                    'todays_info'.tr,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                      fontFamily: 'NotoSansMalayalam',
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  // Todays Savings Card
                  Obx(() => _buildTodayInfoCard(
                        icon: Icons.savings,
                        title: 'todays_savings'.tr,
                        value: '₹${NumberFormat('#,##,###').format(controller.todaySavings.value)}',
                        iconColor: Colors.amber.shade700,
                        onTap: () => Get.toNamed('/ledger'),
                      )),
                  const SizedBox(height: 12),
                  
                  // Todays Attendance Card
                  Obx(() => _buildTodayInfoCard(
                        icon: Icons.check_circle,
                        title: 'todays_attendance'.tr,
                        value: controller.todayAttendanceRatio.value,
                        iconColor: Colors.green.shade700,
                        onTap: () => Get.toNamed('/attendance'),
                      )),
                  const SizedBox(height: 80), // spacer for bottom nav bar
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: _buildBottomNavBar(scaffoldKey),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _showAddOptions(context),
          shape: const CircleBorder(),
          backgroundColor: AppColors.primary,
          child: const Icon(Icons.add, color: Colors.white, size: 30),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      ),
    );
  }

  Widget _buildGridItem({
    required IconData icon,
    required Color color,
    required Color iconColor,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 4.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                  fontFamily: 'NotoSansMalayalam',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTodayInfoCard({
    required IconData icon,
    required String title,
    required String value,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return Card(
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: iconColor),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
            fontFamily: 'NotoSansMalayalam',
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textSecondary),
          ],
        ),
        onTap: onTap,
      ),
    );
  }

  Widget _buildBottomNavBar(GlobalKey<ScaffoldState> scaffoldKey) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                _buildNavItem(Icons.home, Icons.home_outlined, 'home'.tr, true, () {}),
                _buildNavItem(Icons.account_balance_wallet, Icons.account_balance_wallet_outlined, 'ledger'.tr, false, () {
                  Get.toNamed('/ledger');
                }),
              ],
            ),
            Row(
              children: [
                _buildNavItem(Icons.analytics, Icons.analytics_outlined, 'reports'.tr, false, () {
                  Get.toNamed('/reports');
                }),
                _buildNavItem(Icons.menu, Icons.menu, 'menu'.tr, false, () {
                  scaffoldKey.currentState?.openDrawer();
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData selectedIcon, IconData unselectedIcon, String label, bool isSelected, VoidCallback onTap) {
    return MaterialButton(
      minWidth: 80,
      onPressed: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isSelected ? selectedIcon : unselectedIcon,
            color: isSelected ? AppColors.primary : AppColors.textSecondary,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? AppColors.primary : AppColors.textSecondary,
              fontFamily: 'NotoSansMalayalam',
            ),
          ),
        ],
      ),
    );
  }

  void _showAddOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'ചേർക്കുക',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: AppColors.primaryLight, shape: BoxShape.circle),
                  child: const Icon(Icons.savings, color: AppColors.primary),
                ),
                title: Text('add_savings'.tr, style: const TextStyle(fontWeight: FontWeight.bold, fontFamily: 'NotoSansMalayalam')),
                onTap: () {
                  Navigator.pop(context);
                  Get.toNamed('/add-savings');
                },
              ),
              const Divider(),
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.pink.shade50, shape: BoxShape.circle),
                  child: Icon(Icons.monetization_on, color: Colors.pink.shade700),
                ),
                title: Text('new_loan'.tr, style: const TextStyle(fontWeight: FontWeight.bold, fontFamily: 'NotoSansMalayalam')),
                onTap: () {
                  Navigator.pop(context);
                  Get.toNamed('/add-loan');
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showMembersListBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          maxChildSize: 0.9,
          initialChildSize: 0.7,
          minChildSize: 0.5,
          builder: (context, scrollController) {
            return Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 5,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  Text(
                    'members'.tr,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                      fontFamily: 'NotoSansMalayalam',
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      itemCount: controller.membersList.length,
                      itemBuilder: (context, index) {
                        final member = controller.membersList[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            leading: ProfileAvatar(name: member.name),
                            title: Text(
                              member.name,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontFamily: 'NotoSansMalayalam'),
                            ),
                            subtitle: Text(
                              'ID: ${member.id} | ${member.phone}',
                              style: const TextStyle(fontSize: 12),
                            ),
                            trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                            onTap: () {
                              Navigator.pop(context);
                              Get.toNamed('/member-details', arguments: member);
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class NumberFormat {
  final String pattern;
  NumberFormat(this.pattern);

  String format(double value) {
    return value.toStringAsFixed(0);
  }
}
