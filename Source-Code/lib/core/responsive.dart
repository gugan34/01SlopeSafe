import 'package:material_ui/material_ui.dart';

import 'app_constants.dart';

/// Device size categories for responsive layouts across phones and tablets.
enum DeviceSize { phone, tablet, desktop }

abstract final class Responsive {
  static DeviceSize of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= AppConstants.desktopBreakpoint) {
      return DeviceSize.desktop;
    }
    if (width >= AppConstants.tabletBreakpoint) {
      return DeviceSize.tablet;
    }
    return DeviceSize.phone;
  }

  static bool isPhone(BuildContext context) => of(context) == DeviceSize.phone;

  static bool isTabletOrLarger(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= AppConstants.tabletBreakpoint;

  /// Horizontal padding scaled for phone vs. tablet viewports.
  static EdgeInsets screenPadding(BuildContext context) {
    final isWide = isTabletOrLarger(context);
    return EdgeInsets.symmetric(
      horizontal: isWide ? AppConstants.spaceLg : AppConstants.spaceMd,
      vertical: AppConstants.spaceMd,
    );
  }
}
