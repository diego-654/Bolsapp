import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/external/login/providers/login_provider.dart';
import 'package:sab_bolsapp/features/external/login/views/mobile/login_view.dart';
import 'package:sab_bolsapp/features/external/login/views/web/login_view.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/services/platform_service.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  LoginScreenState createState() => LoginScreenState();
}

class LoginScreenState extends ConsumerState<LoginScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(loginProvider.notifier).initData();
      ref.read(loaderProvider.notifier).dismissCambipointLoader();
      ref.read(loaderProvider.notifier).dismissLoader();
    });
  }

  @override
  Widget build(BuildContext context) {
    return PlatformService.view(
      mobileView: const LoginMobileView(),
      webView: const LoginWebView(),
      context: context,
    );
  }
}
