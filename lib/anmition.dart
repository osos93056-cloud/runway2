import 'package:flutter/material.dart';

class MoveImage extends StatefulWidget {
  final String image;

  const MoveImage({super.key, required this.image});

  @override
  State<MoveImage> createState() => _MoveImageState();
}

class _MoveImageState extends State<MoveImage>
    with SingleTickerProviderStateMixin {

  late final AnimationController c;

  @override
  void initState() {
    super.initState();

    c = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return AnimatedBuilder(
      animation: c,
      builder: (_, child) {
        return Transform.translate(
          offset: Offset(
            w - (w * 2 * c.value),
            0,
          ),
          child: child,
        );
      },
      child: Image.asset(
        widget.image,
        width: 120,
      ),
    );
  }
}