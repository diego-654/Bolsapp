import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/shared/widgets/tabs_dashboard.dart';

class LayoutDashboardMobile extends ConsumerStatefulWidget {
  const LayoutDashboardMobile({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  SafLayoutHomeState createState() => SafLayoutHomeState();
}

class SafLayoutHomeState extends ConsumerState<LayoutDashboardMobile> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const TabsDashboard(),
      body: widget.child,
    );
  }
}
