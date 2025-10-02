import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/shared/widgets/tabs_cambipoint.dart';

class LayoutCambipointMobile extends ConsumerStatefulWidget {
  const LayoutCambipointMobile({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  LayoutCambipointMobileState createState() => LayoutCambipointMobileState();
}

class LayoutCambipointMobileState extends ConsumerState<LayoutCambipointMobile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const TabsCambipoint(),
      
      body: widget.child,
    );
  }
}
