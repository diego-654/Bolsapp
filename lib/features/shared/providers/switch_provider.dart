import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/dashboard/services/dashboard_service.dart';

final switchProvider =
    StateNotifierProvider<SwitchNotifier, SwitchState>((ref) {
  return SwitchNotifier(ref);
});

class SwitchNotifier extends StateNotifier<SwitchState> {
  SwitchNotifier(this.ref) : super(SwitchState());
  final Ref ref;
  final DashboardService dashboardService = DashboardService();

  changeSwitchState() async {
    state = state.copyWith(
      isDarkMode: !state.isDarkMode,
    );
    await dashboardService.setIsDarkTheme(state.isDarkMode);
  }

  setSwitchState(bool status) async {
    state = state.copyWith(
      isDarkMode: status,
    );
    await dashboardService.setIsDarkTheme(status);
  }

  getTheme() async {
    final isDarkTheme = await dashboardService.getIsDarkTheme();
    ref.read(switchProvider.notifier).setSwitchState(isDarkTheme);
  }
}

class SwitchState {
  final bool isDarkMode;

  SwitchState({
    this.isDarkMode = false,
  });

  SwitchState copyWith({
    bool? isDarkMode,
  }) =>
      SwitchState(
        isDarkMode: isDarkMode ?? this.isDarkMode,
      );
}
