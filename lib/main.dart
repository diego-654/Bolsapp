import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/config/theme/app_theme.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/breakpoints.dart';
import 'package:sab_bolsapp/constants/environment.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/inactivity_detector.dart';
import 'package:sab_bolsapp/features/shared/widgets/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() async {
  await Environment.initEnvironment();
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  if (!kIsWeb) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
  }

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: AppColors.appBarDark,
    ),
  );

  runApp(
    const ProviderScope(
      child: MainApp(),
    ),
  );
}

class MainApp extends ConsumerStatefulWidget {
  const MainApp({super.key});

  @override
  MainAppState createState() => MainAppState();
}

class MainAppState extends ConsumerState<MainApp> {
  RouterType get routerType {
    final screen = MediaQuery.of(context).size;

    if (kIsWeb) {
      if (screen.width > Breakpoints.mobile) {
        return RouterType.webDesktop;
      } else {
        return RouterType.webMobile;
      }
    } else {
      return RouterType.mobile;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return MaterialApp.router(
      title: 'Coril SAB',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.getTheme(isDarkMode),
      routerConfig: AppRouter.getAppRouter(routerType),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('es')],
      builder: (context, child) {
        return InactivityDetector(
          child: Services(
            child: child!,
          ),
        );
      },
    );
  }
}
