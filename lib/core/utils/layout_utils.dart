import 'package:flutter/widgets.dart';

import '../constants/app_constants.dart';

class LayoutUtils {
  LayoutUtils._();

  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.width > AppConstants.tabletBreakpoint;
  }

  static double pagePadding(BuildContext context) {
    return isTablet(context)
        ? AppConstants.tabletPadding
        : AppConstants.mobilePadding;
  }
}
