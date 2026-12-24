import 'package:flutter/material.dart';

/// Centers content and caps its width on large screens (web/tablet),
/// preserving the original 500px responsive behavior.
class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final double maxWidth;
  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth = 500,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    return Center(
      child: SizedBox(
        width: screenWidth > 600 ? maxWidth : screenWidth,
        child: child,
      ),
    );
  }
}
