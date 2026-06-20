import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_widgets.dart';
import '../../../core/widgets/kudumbashree_logo.dart';
import '../../controllers/controllers.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    // Make sure controller is initialized
    final controller = Get.put(OnboardingController());

    return ResponsiveWrapper(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Header logo on slide 1
              Obx(
                () => controller.currentPage.value == 0
                    ? const Padding(
                        padding: EdgeInsets.only(top: 50),
                        child: Hero(tag: 'app_logo', child: KudumbashreeLogo(size: 150, showText: true, darkText: true)),
                      )
                    : const SizedBox(height: 24),
              ),

              // Slide content
              Expanded(
                child: PageView(
                  controller: controller.pageController,
                  onPageChanged: (index) => controller.currentPage.value = index,
                  children: [_buildSlide1(context), _buildSlide2(context), _buildSlide3()],
                ),
              ),

              // Dots and Button at bottom
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Dot indicators
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(3, (index) {
                        return Obx(() {
                          final isSelected = controller.currentPage.value == index;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            height: 8,
                            width: isSelected ? 24 : 8,
                            decoration: BoxDecoration(color: isSelected ? AppColors.primary : Colors.grey.shade300, borderRadius: BorderRadius.circular(4)),
                          );
                        });
                      }),
                    ),
                    const SizedBox(height: 32),

                    // Action Button
                    CustomButton(text: 'next'.tr, onPressed: () => controller.nextPage()),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSlide1(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        //mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/onboarding_women.png', height: MediaQuery.of(context).size.height * 0.30, fit: BoxFit.contain),
          const SizedBox(height: 40),
          // Text(
          //   'കുടുംബശ്രീ Accounts App',
          //   style: const TextStyle(
          //     fontSize: 22,
          //     fontWeight: FontWeight.bold,
          //     color: AppColors.textPrimary,
          //     fontFamily: 'NotoSansMalayalam',
          //   ),
          // ),
          // const SizedBox(height: 12),
          Text(
            'കുടുംബശ്രീ പ്രവർത്തനങ്ങൾക്ക് ഒരു സമഗ്ര ഡിജിറ്റൽ പരിഹാരം',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
              fontFamily: 'NotoSansMalayalam',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSlide2(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'onboarding_title_1'.tr,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textMain, fontFamily: 'NotoSansMalayalam'),
          ),
          const SizedBox(height: 16),
          Text(
            'onboarding_desc_1'.tr,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 15, color: AppColors.textSecondary, height: 1.5, fontFamily: 'NotoSansMalayalam'),
          ),
          const SizedBox(height: 40),
          // Illustration
          Image.asset('assets/images/onboarding_slide_image.png',height: MediaQuery.of(context).size.height * 0.30, fit: BoxFit.contain),
        ],
      ),
    );
  }

  Widget _buildSlide3() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'onboarding_title_2'.tr,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textMain, fontFamily: 'NotoSansMalayalam'),
          ),
          const SizedBox(height: 16),
          Text(
            'onboarding_desc_2'.tr,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 15, color: AppColors.textSecondary, height: 1.5, fontFamily: 'NotoSansMalayalam'),
          ),
          const SizedBox(height: 40),
          // Mock phone dashboard card
          _buildFeaturesMockup(),
        ],
      ),
    );
  }

  // Helpers to draw modern procedurally-generated graphics
  Widget _buildFeaturesMockup() {
    return Container(
      width: 250,
      height: 300,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.shade200, width: 3),
        boxShadow: [BoxShadow(color: Colors.purple.withOpacity(0.1), blurRadius: 20, spreadRadius: 2)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildMockItem(Icons.savings, 'Savings', Colors.purple),
          _buildMockItem(Icons.monetization_on, 'Loan', Colors.indigo),
          _buildMockItem(Icons.how_to_reg, 'Attendance', Colors.teal),
          _buildMockItem(Icons.analytics, 'Reports', Colors.orange),
        ],
      ),
    );
  }

  Widget _buildMockItem(IconData icon, String label, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(color: color.withOpacity(0.15), shape: BoxShape.circle),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              const SizedBox(height: 2),
              Container(height: 4, width: 40, color: Colors.grey.shade200),
            ],
          ),
        ),
        const Icon(Icons.check_circle, color: Colors.green, size: 16),
      ],
    );
  }
}
