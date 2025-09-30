import 'package:flutter/material.dart';
import '../theme/dynamic_colors.dart';
import 'dart:math' as math;
import 'dart:ui';

/// A beautiful glassmorphic card with blur effect and optional gradient
class GlassmorphicCard extends StatelessWidget {
  final Widget child;
  final double opacity;
  final double borderRadius;
  final List<Color>? gradientColors;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;

  const GlassmorphicCard({
    Key? key,
    required this.child,
    this.opacity = 0.8,
    this.borderRadius = 24,
    this.gradientColors,
    this.padding = const EdgeInsets.all(16.0),
    this.margin = const EdgeInsets.symmetric(vertical: 8),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: DynamicColors.glassBackground(context).withOpacity(opacity),
              borderRadius: BorderRadius.circular(borderRadius),
              border: Border.all(
                color: DynamicColors.glassBorder(context),
              ),
              gradient: gradientColors != null
                ? LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: gradientColors!,
                  )
                : null,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// A custom painter that creates decorative bubbles
class BubblesPainter extends CustomPainter {
  final Color color;
  final int bubbleCount;
  final List<_Bubble> bubbles = [];

  BubblesPainter({
    required this.color,
    this.bubbleCount = 20,
  }) {
    final random = math.Random();
    for (int i = 0; i < bubbleCount; i++) {
      bubbles.add(
        _Bubble(
          x: random.nextDouble(),
          y: random.nextDouble(),
          size: random.nextDouble() * 0.1 + 0.05,
        ),
      );
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    for (final bubble in bubbles) {
      final radius = size.width * bubble.size;
      canvas.drawCircle(
        Offset(bubble.x * size.width, bubble.y * size.height),
        radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Helper class for bubble data
class _Bubble {
  final double x;
  final double y;
  final double size;

  _Bubble({required this.x, required this.y, required this.size});
}

/// A widget that creates a floating animation effect
class FloatingWidget extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final double maxOffset;

  const FloatingWidget({
    Key? key,
    required this.child,
    this.duration = const Duration(seconds: 3),
    this.maxOffset = 10.0,
  }) : super(key: key);

  @override
  State<FloatingWidget> createState() => _FloatingWidgetState();
}

class _FloatingWidgetState extends State<FloatingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat(reverse: true);

    _animation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset(0, widget.maxOffset / 100),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _animation,
      child: widget.child,
    );
  }
}
