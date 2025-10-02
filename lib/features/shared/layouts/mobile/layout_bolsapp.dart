import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/shared/widgets/tabs_bolsapp.dart';

class LayoutBolsappMobile extends ConsumerStatefulWidget {
  const LayoutBolsappMobile({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  SafLayoutBolsappState createState() => SafLayoutBolsappState();
}

class SafLayoutBolsappState extends ConsumerState<LayoutBolsappMobile> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const TabsBolsapp(),
      body: widget.child,
    );
  }
}
