import 'package:get/get.dart';

import '../core/constants/app_constants.dart';
import '../presentation/bindings/client_form_binding.dart';
import '../presentation/bindings/clients_binding.dart';
import '../presentation/bindings/create_invoice_binding.dart';
import '../presentation/bindings/dashboard_binding.dart';
import '../presentation/bindings/invoice_detail_binding.dart';
import '../presentation/bindings/invoices_binding.dart';
import '../presentation/bindings/pdf_preview_binding.dart';
import '../presentation/bindings/reports_binding.dart';
import '../presentation/bindings/search_binding.dart';
import '../presentation/bindings/settings_binding.dart';
import '../presentation/bindings/splash_binding.dart';
import '../presentation/bindings/tax_config_binding.dart';
import '../presentation/screens/client_form_screen.dart';
import '../presentation/screens/client_list_screen.dart';
import '../presentation/screens/create_invoice_screen.dart';
import '../presentation/screens/dashboard_screen.dart';
import '../presentation/screens/invoice_detail_screen.dart';
import '../presentation/screens/invoice_list_screen.dart';
import '../presentation/screens/pdf_preview_screen.dart';
import '../presentation/screens/reports_screen.dart';
import '../presentation/screens/search_screen.dart';
import '../presentation/screens/settings_screen.dart';
import '../presentation/screens/splash_screen.dart';
import '../presentation/screens/tax_config_screen.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final List<GetPage<dynamic>> pages = <GetPage<dynamic>>[
    GetPage<dynamic>(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(
        milliseconds: AppConstants.transitionDurationMs,
      ),
    ),
    GetPage<dynamic>(
      name: AppRoutes.dashboard,
      page: () => const DashboardScreen(),
      binding: DashboardBinding(),
      transition: Transition.noTransition,
      transitionDuration: Duration.zero,
    ),
    GetPage<dynamic>(
      name: AppRoutes.clients,
      page: () => const ClientListScreen(),
      binding: ClientsBinding(),
      transition: Transition.noTransition,
      transitionDuration: Duration.zero,
    ),
    GetPage<dynamic>(
      name: AppRoutes.clientForm,
      page: () => const ClientFormScreen(),
      binding: ClientFormBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(
        milliseconds: AppConstants.transitionDurationMs,
      ),
    ),
    GetPage<dynamic>(
      name: AppRoutes.invoices,
      page: () => const InvoiceListScreen(),
      binding: InvoicesBinding(),
      transition: Transition.noTransition,
      transitionDuration: Duration.zero,
    ),
    GetPage<dynamic>(
      name: AppRoutes.createInvoice,
      page: () => const CreateInvoiceScreen(),
      binding: CreateInvoiceBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(
        milliseconds: AppConstants.transitionDurationMs,
      ),
    ),
    GetPage<dynamic>(
      name: AppRoutes.invoiceDetail,
      page: () => const InvoiceDetailScreen(),
      binding: InvoiceDetailBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(
        milliseconds: AppConstants.transitionDurationMs,
      ),
    ),
    GetPage<dynamic>(
      name: AppRoutes.pdfPreview,
      page: () => const PdfPreviewScreen(),
      binding: PdfPreviewBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(
        milliseconds: AppConstants.transitionDurationMs,
      ),
    ),
    GetPage<dynamic>(
      name: AppRoutes.settings,
      page: () => const SettingsScreen(),
      binding: SettingsBinding(),
      transition: Transition.noTransition,
      transitionDuration: Duration.zero,
    ),
    GetPage<dynamic>(
      name: AppRoutes.taxConfig,
      page: () => const TaxConfigScreen(),
      binding: TaxConfigBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(
        milliseconds: AppConstants.transitionDurationMs,
      ),
    ),
    GetPage<dynamic>(
      name: AppRoutes.reports,
      page: () => const ReportsScreen(),
      binding: ReportsBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(
        milliseconds: AppConstants.transitionDurationMs,
      ),
    ),
    GetPage<dynamic>(
      name: AppRoutes.search,
      page: () => const SearchScreen(),
      binding: SearchBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(
        milliseconds: AppConstants.transitionDurationMs,
      ),
    ),
  ];
}
