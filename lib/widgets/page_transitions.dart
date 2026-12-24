import 'package:flutter/material.dart';

import '../services/settings_service.dart';

/// Consistent fade + slide page transition used across the app.
/// Falls back to a plain fade when reduced motion is enabled.
Route<T> fadeSlideRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 350),
    reverseTransitionDuration: const Duration(milliseconds: 250),
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      if ((MediaQuery.disableAnimationsOf(context) || !SettingsService.animationsEnabled)) {
        return FadeTransition(opacity: animation, child: child);
      }
      final curved =
          CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.06),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}
