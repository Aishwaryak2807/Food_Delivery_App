import 'package:flutter/material.dart';

class HomeGestureDetector extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;

  const HomeGestureDetector({
    super.key,
    required this.child,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, // executes the callback passed
      behavior: HitTestBehavior.opaque, // allows taps even on empty spaces
      child: child,
    );
  }
}
