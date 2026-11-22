import 'package:flutter/widgets.dart';

import 'breakpoints.dart';


T responsiveValue<T>(
  BuildContext context, {
  required T xs,
  T? sm,
  T? md,
  T? lg,
  T? xl,
}) {
  final width = MediaQuery.sizeOf(context).width;
  final breakpoint = Breakpoints.of(width);
  return switch (breakpoint) {
    AppBreakpoint.xs => xs,
    AppBreakpoint.sm => sm ?? xs,
    AppBreakpoint.md => md ?? sm ?? xs,
    AppBreakpoint.lg => lg ?? md ?? sm ?? xs,
    AppBreakpoint.xl => xl ?? lg ?? md ?? sm ?? xs,
  };
}
