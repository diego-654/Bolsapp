import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ContainerMontoInput extends ConsumerWidget {
  const ContainerMontoInput({
    super.key,
    required this.child,
    this.height = 58,
    this.width = double.infinity,
    this.hasFocus = false,
    this.completed = false,
    this.padding,
    this.borderRadius = 8,
    this.constraints,
  });

  final Widget child;
  final double? height;
  final double? width;
  final bool hasFocus;
  final bool completed;
  final EdgeInsets? padding;
  final double? borderRadius;
  final BoxConstraints? constraints;

  @override
  Widget build(BuildContext context, ref) {
    return Container(
      padding: padding,
      height: height,
      width: width,
      constraints: constraints,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(borderRadius ?? 10),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: child,
      ),
    );
  }
}
