import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import 'app_routes.dart';

class InvoiceRouteGuard extends GetMiddleware {
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    final dynamic args = Get.arguments;
    if (args is! Map || args['invoiceId'] == null) {
      return const RouteSettings(name: AppRoutes.invoices);
    }
    return null;
  }
}

class PdfRouteGuard extends GetMiddleware {
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    final dynamic args = Get.arguments;
    if (args is! Map || args['invoiceId'] == null) {
      return const RouteSettings(name: AppRoutes.invoices);
    }
    return null;
  }
}
