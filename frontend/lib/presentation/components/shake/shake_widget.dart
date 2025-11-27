import 'dart:async';

import 'package:flutter/material.dart';

import 'shake_mode.dart';

class ShakeWidget extends StatefulWidget {
  final child;
  final duration;
  final ShakeMode shakeMode;
  final double shakeWidth;

  const ShakeWidget({
    this.child,
    this.duration,
    required this.shakeWidth,
    required this.shakeMode,
  });

  @override
  State<StatefulWidget> createState() => _ShakeWidgetState();
}

class _ShakeWidgetState extends State<ShakeWidget>
    with TickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  @override
  void initState() {
    controller = AnimationController(
        duration: const Duration(milliseconds: 40), vsync: this);
    animation = Tween(begin: 0.0, end: widget.shakeWidth).animate(controller);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.shakeMode == ShakeMode.None) {
      controller.stop();
    } else {
      controller.repeat(reverse: true);
      if (widget.shakeMode == ShakeMode.Once) {
        Timer(Duration(milliseconds: widget.duration), () => controller.stop());
      }
    }
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        double x = 0;
        if (animation.value != widget.shakeWidth) {
          x = animation.value - (widget.shakeWidth / 2);
        }
        return Transform.translate(
          offset: Offset(x, 0),
          child: widget.child,
        );
      },
    );
  }
}
