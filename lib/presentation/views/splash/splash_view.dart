import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_widgets.dart';
import '../../../core/widgets/kudumbashree_logo.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  void _navigateToNext() async {
    // 3 seconds delay for splash
    await Future.delayed(const Duration(seconds: 3));
    Get.offNamed('/onboarding');
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return ResponsiveWrapper(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          bottom: false, // let the bottom banner fill the bottom safe area
          child: Column(
            children: [
              SizedBox(height: height * 0.15),

              // Top Logo and App Name
              Hero(
                tag: 'app_logo',
                child: KudumbashreeLogo(size: width * 0.45, showText: true, darkText: true),
              ),
              const SizedBox(height: 8),

              // Tagline
              const Text(
                'എല്ലാം എളുപ്പം, കണക്കുകൾ വ്യക്തം',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textSecondary, fontFamily: 'NotoSansMalayalam'),
              ),

              const Spacer(),

              // Middle Image (Ladies looking at phone)
              Image.asset('assets/images/onboarding_women.png', height: 240, width: width, fit: BoxFit.cover),

              const Spacer(),

              // Bottom banner filling width
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
                ),
                child: SafeArea(
                  top: false,
                  child: Center(
                    child: Text(
                      'sub_tagline'.tr, // Malayalam | Simple | Secure | Offline
                      style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold, fontFamily: 'NotoSansMalayalam', letterSpacing: 0.5),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
