import 'package:flutter/material.dart';
import 'package:shopwave/constants/global_variables.dart';
 
/// A lightweight shimmer skeleton block used for loading states.
///
/// No external dependency — the shimmer is produced with a moving
/// [LinearGradient] driven by a repeating [AnimationController].
class Skeleton extends StatefulWidget {
  final double? width;
  final double height;
  final double radius;
 
  const Skeleton({
    super.key,
    this.width,
    this.height = 16,
    this.radius = GlobalVariables.radiusS,
  });
 
  @override
  State<Skeleton> createState() => _SkeletonState();
}
 
class _SkeletonState extends State<Skeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
 
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }
 
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
 
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.radius),
            gradient: LinearGradient(
              begin: Alignment(-1.0 - 2 * _controller.value, 0),
              end: Alignment(1.0 - 2 * _controller.value, 0),
              colors: const [
                Color(0xFFEDEEF1),
                Color(0xFFF7F8FA),
                Color(0xFFEDEEF1),
              ],
              stops: const [0.35, 0.5, 0.65],
            ),
          ),
        );
      },
    );
  }
}