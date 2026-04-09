import 'package:flutter/material.dart';

/// Breakpoint constants for ChurchVitals
abstract class Breakpoints {
  static const double mobile = 600;
  static const double desktop = 1024;
  static const double maxContentWidth = 1200;
}

/// Quick breakpoint checks from any BuildContext
extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;

  bool get isMobile => screenWidth < Breakpoints.mobile;
  bool get isTablet =>
      screenWidth >= Breakpoints.mobile && screenWidth < Breakpoints.desktop;
  bool get isDesktop => screenWidth >= Breakpoints.desktop;
  bool get isWide => screenWidth >= Breakpoints.mobile; // tablet or desktop

  /// Adaptive horizontal page padding
  EdgeInsets get pagePadding {
    if (isDesktop) return const EdgeInsets.symmetric(horizontal: 48);
    if (isTablet) return const EdgeInsets.symmetric(horizontal: 32);
    return const EdgeInsets.symmetric(horizontal: 24);
  }
}

/// A widget that renders different layouts for mobile / tablet / desktop.
/// Falls back gracefully: desktop → tablet → mobile.
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    required this.mobile, super.key,
    this.tablet,
    this.desktop,
  });

  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  @override
  Widget build(BuildContext context) {
    if (context.isDesktop && desktop != null) return desktop!;
    if (context.isWide && tablet != null) return tablet!;
    return mobile;
  }
}

/// Wraps page content in a centered, max-width constrained shell.
/// Use this as the root child of Scaffold.body on all pages.
class PageShell extends StatelessWidget {
  const PageShell({
    required this.child, super.key,
    this.maxWidth = Breakpoints.maxContentWidth,
    this.padding,
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: padding ?? context.pagePadding,
          child: child,
        ),
      ),
    );
  }
}

/// A master-detail layout: left panel (fixed width) + right content area.
/// On mobile, shows only the left panel or uses a callback to push detail.
class MasterDetailLayout extends StatelessWidget {
  const MasterDetailLayout({
    required this.master, required this.detail, super.key,
    this.masterWidth = 320,
    this.dividerColor,
  });

  final Widget master;
  final Widget detail;
  final double masterWidth;
  final Color? dividerColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: masterWidth,
          child: master,
        ),
        VerticalDivider(
          width: 1,
          thickness: 1,
          color: dividerColor ?? Theme.of(context).dividerColor,
        ),
        Expanded(child: detail),
      ],
    );
  }
}
