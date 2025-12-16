import 'dart:math';
import 'package:flutter/material.dart';
import 'flip_direcation.dart';

class FlipCardWidget extends StatefulWidget {
  final Widget front;
  final Widget back;
  final FlipAxis axis;
  final FlipSide side;
  final Duration duration;
  final double borderRadius;

  const FlipCardWidget({
    super.key,
    required this.front,
    required this.back,
    this.axis = FlipAxis.horizontal,
    this.side = FlipSide.forward, // RIGHT
    this.duration = const Duration(milliseconds: 600),
    this.borderRadius = 12,
  });

  @override
  State<FlipCardWidget> createState() => _FlipCardWidgetState();
}

class _FlipCardWidgetState extends State<FlipCardWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  bool _showFront = true;   // RIGHT / LEFT toggle
  bool _isAnimating = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    /// 🔑 animation end → swap content + reset controller
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _showFront = !_showFront;
          _isAnimating = false;
        });

        _controller.value = 0; // silent reset (NO direction change)
      }
    });
  }

  /// 🔥 ALWAYS SAME DIRECTION
  void _flip() {
    if (_isAnimating) return;

    _isAnimating = true;
    _controller.forward(from: 0); // always forward
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _flip,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, __) {
          final angle = _controller.value * pi;

          // 🔑 content depends on angle + state
          final showFrontNow =
          angle < pi / 2 ? _showFront : !_showFront;

          final direction =
          widget.side == FlipSide.forward ? 1.0 : -1.0;

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(
                widget.axis == FlipAxis.horizontal
                    ? angle * direction
                    : 0,
              )
              ..rotateX(
                widget.axis == FlipAxis.vertical
                    ? angle * direction
                    : 0,
              ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius:
                BorderRadius.circular(widget.borderRadius),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 12,
                    offset: Offset(0, 6),
                  )
                ],
              ),
              child: showFrontNow
                  ? widget.front
                  : Transform(
                alignment: Alignment.center,
                transform: (angle > 0 && angle < pi)
                    ? (widget.axis == FlipAxis.horizontal
                    ? Matrix4.rotationY(pi)
                    : Matrix4.rotationX(pi))
                    : Matrix4.identity(), // 🔥 animation end → seedha
                child: widget.back,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
