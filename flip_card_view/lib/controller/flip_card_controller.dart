import 'package:flutter/material.dart';

class FlipCardController {
  late AnimationController controller;

  void flip() {
    if (controller.isAnimating) return;

    if (controller.status == AnimationStatus.completed) {
      controller.reset();
    } else {
      controller.forward();
    }
  }
}