import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/dashboard/models/dashboard_response.dart';
import 'package:sab_bolsapp/features/dashboard/services/dashboard_service.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/portafolios/services/portafolios_service.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';

final dashboardProvider =
    StateNotifierProvider<DashboardNotifier, DashboardState>((ref) {
  return DashboardNotifier(ref);
});

class DashboardNotifier extends StateNotifier<DashboardState> {
  DashboardNotifier(this.ref) : super(DashboardState());
  final Ref ref;

  initData() {
    state = state.copyWith(
      dataDashboard: () => null,
    );
  }

  getDashboard() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final Portafolio? portafolio = await PortafoliosService().getPortafolio();
      final DashboardResponse response = await DashboardService.getConsolidado(
        codigoCliente: portafolio?.codigoSab.toString() ?? '',
      );
      if (response.success) {
        state = state.copyWith(
          dataDashboard: () => response.data,
        );
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    } finally {
      ref.read(loaderProvider.notifier).dismissLoader();
    }
  }
}

class DashboardState {
  final DataDashboard? dataDashboard;

  DashboardState({
    this.dataDashboard,
  });

  DashboardState copyWith({ValueGetter<DataDashboard?>? dataDashboard}) =>
      DashboardState(
        dataDashboard:
            dataDashboard != null ? dataDashboard() : this.dataDashboard,
      );
}
