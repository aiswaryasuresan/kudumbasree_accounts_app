import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_widgets.dart';
import '../../controllers/controllers.dart';

class AttendanceView extends GetView<AttendanceController> {
  const AttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AttendanceController());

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
            'attendance_register'.tr,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontFamily: 'NotoSansMalayalam',
            ),
          ),
        ),
        body: Column(
          children: [
            // Date Selection Header
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'ഹാജർ തീയതി:',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                      fontFamily: 'NotoSansMalayalam',
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      DateTime? date = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2030),
                      );
                      if (date != null) {
                        final dateStr = '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
                        controller.loadAttendanceForDate(dateStr);
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Obx(() => Text(
                                controller.selectedDate.value,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary,
                                ),
                              )),
                          const SizedBox(width: 8),
                          const Icon(Icons.keyboard_arrow_down, color: AppColors.primary, size: 18),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            
            // Attendance List
            Expanded(
              child: Obx(() {
                if (controller.membersList.isEmpty) {
                  return const Center(
                    child: Text(
                      'അംഗങ്ങൾ ലഭ്യമല്ല',
                      style: TextStyle(fontFamily: 'NotoSansMalayalam', color: AppColors.textSecondary),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: controller.membersList.length,
                  itemBuilder: (context, index) {
                    final member = controller.membersList[index];
                    final isPresent = controller.attendanceMap[member.id] ?? true;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: ProfileAvatar(name: member.name),
                        title: Text(
                          member.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                            fontFamily: 'NotoSansMalayalam',
                          ),
                        ),
                        trailing: InkWell(
                          onTap: () {
                            controller.toggleAttendance(member.id);
                            controller.attendanceMap.refresh();
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            width: 26,
                            height: 26,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isPresent ? AppColors.success : Colors.transparent,
                              border: Border.all(
                                color: isPresent ? AppColors.success : Colors.grey.shade400,
                                width: 2,
                              ),
                            ),
                            child: isPresent
                                ? const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 16,
                                  )
                                : null,
                          ),
                        ),
                        onTap: () {
                          controller.toggleAttendance(member.id);
                          controller.attendanceMap.refresh();
                        },
                      ),
                    );
                  },
                );
              }),
            ),
            
            // Save Button
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: SafeArea(
                child: CustomButton(
                  text: 'save_attendance'.tr,
                  onPressed: () => controller.saveAttendance(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
