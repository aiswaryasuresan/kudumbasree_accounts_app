import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/localization/translations.dart';
import 'core/services/local_db_service.dart';
import 'core/theme/app_theme.dart';
import 'presentation/controllers/controllers.dart';
import 'presentation/views/splash/splash_view.dart';
import 'presentation/views/onboarding/onboarding_view.dart';
import 'presentation/views/language/language_view.dart';
import 'presentation/views/dashboard/dashboard_view.dart';
import 'presentation/views/ledger/ledger_view.dart';
import 'presentation/views/ledger/add_savings_view.dart';
import 'presentation/views/loan/loan_view.dart';
import 'presentation/views/loan/add_loan_view.dart';
import 'presentation/views/attendance/attendance_view.dart';
import 'presentation/views/reports/reports_view.dart';
import 'presentation/views/passbook/passbook_view.dart';
import 'presentation/views/reminders/reminders_view.dart';
import 'presentation/views/members/member_details_view.dart';
import 'presentation/views/group_overview/group_overview_view.dart';
import 'presentation/views/settings/settings_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize offline database service
  final dbService = LocalDbService();
  await dbService.init();
  Get.put(dbService);

  // Initialize global controllers
  Get.put(AppController());
  Get.put(DashboardController());
  Get.put(LedgerController());
  Get.put(LoanController());
  Get.put(AttendanceController());
  Get.put(RemindersController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appController = Get.find<AppController>();

    return GetMaterialApp(
      title: 'Kudumbashree Accounts App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      
      // Localization configuration
      translations: AppTranslations(),
      locale: Locale(appController.currentLanguage.value),
      fallbackLocale: const Locale('ml'),
      
      // Default view
      initialRoute: '/splash',
      
      // Routes mapping all 17 screens/features
      getPages: [
        GetPage(name: '/splash', page: () => const SplashView()),
        GetPage(name: '/onboarding', page: () => const OnboardingView()),
        GetPage(name: '/language', page: () => const LanguageView()),
        GetPage(name: '/dashboard', page: () => const DashboardView()),
        GetPage(name: '/ledger', page: () => const SavingsLedgerView()),
        GetPage(name: '/add-savings', page: () => const AddSavingsView()),
        GetPage(name: '/loans', page: () => const LoanManagerView()),
        GetPage(name: '/add-loan', page: () => const AddLoanView()),
        GetPage(name: '/attendance', page: () => const AttendanceView()),
        GetPage(name: '/reports', page: () => const ReportsView()),
        GetPage(name: '/passbook', page: () => const PassbookView()),
        GetPage(name: '/reminders', page: () => const RemindersView()),
        GetPage(name: '/member-details', page: () => const MemberDetailsView()),
        GetPage(name: '/group-overview', page: () => const GroupOverviewView()),
        GetPage(name: '/settings', page: () => const SettingsView()),
      ],
    );
  }
}
