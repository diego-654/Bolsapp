import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_button.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_cambipoint_appbar.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/models/cambipoint_ctas_bancarias_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/providers/cambipoint_ctas_bancarias_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/widgets/input_banco.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/widgets/input_nro_cuenta.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/widgets/input_tipo_cuenta.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/widgets/input_tipo_moneda.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CambipointNuevaCtaBancariaScreen extends ConsumerStatefulWidget {
  const CambipointNuevaCtaBancariaScreen({super.key});

  @override
  CambipointNuevaCtaBancariaScreenState createState() =>
      CambipointNuevaCtaBancariaScreenState();
}

class CambipointNuevaCtaBancariaScreenState
    extends ConsumerState<CambipointNuevaCtaBancariaScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final cambipointCtasBancariasState =
        ref.watch(cambipointCtasBancariasProvider);
    return Scaffold(
      appBar: CustomCambipointAppBar(
        onBack: () {
          context.go('/cambipoint-ctas-bancarias');
        },
        text: 'Agregar cuenta bancaria',
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: isDarkMode ? AppColors.greenBackground : Colors.white,
        ),
        padding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: 20,
          bottom: 19 + MediaQuery.of(context).padding.bottom,
        ),
        child: CustomButton(
          text: 'AGREGAR CUENTA',
          width: 366,
          height: 58,
          isEnabled: cambipointCtasBancariasState.bancoSeleccionado != null &&
              cambipointCtasBancariasState.tipoCuentaSeleccionado != null &&
              cambipointCtasBancariasState.tipoMonedaSeleccionado != null &&
              cambipointCtasBancariasState.nroCuenta != '',
          onTap: () {
            final previousEstado = cambipointCtasBancariasState.ctasBancarias.isNotEmpty
                ? cambipointCtasBancariasState.ctasBancarias.last.estado
                : null;
            final availableEstados = cambipointCtasBancariasState.filtrosEstado.where((estado) => estado != previousEstado).toList();
            final randomEstado = (availableEstados..shuffle()).first;

            ref.read(cambipointCtasBancariasProvider.notifier).addCtaBancaria(
              CuentaBancaria(
                id: '${cambipointCtasBancariasState.ctasBancarias.length + 1}',
                banco: cambipointCtasBancariasState.bancoSeleccionado!,
                clienteNombre: 'Diego Garay B.',
                cuentaNombre: cambipointCtasBancariasState.bancoSeleccionado!.nombre,
                nroCuenta: cambipointCtasBancariasState.nroCuenta,
                tipoCambio: cambipointCtasBancariasState.tipoMonedaSeleccionado!.nombre,
                cuentaIcono: cambipointCtasBancariasState.bancoSeleccionado!.icono,
                estado: randomEstado,
              ),
            );
            routerMobile.go('/cambipoint-ctas-bancarias');
          },
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: Container(
        color: isDarkMode ? AppColors.greenBackground : Colors.white,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.only(top: 32),
              sliver: SliverToBoxAdapter(
                child: Center(
                  child: Text(
                    'Recuerda agregar una cuenta propia',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                      color: isDarkMode ? AppColors.green1 : AppColors.green4,
                      height: 18 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(top: 32, left: 24, right: 24),
              sliver: SliverToBoxAdapter(
                child: GestureDetector(
                  onTap: () {
                    routerMobile.push('/cambipoint-nuevo-banco');
                  },
                  child: InputBanco(
                    banco: cambipointCtasBancariasState.banco,
                    labelText: 'Banco',
                    onChangedBanco: (value) {},
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(top: 32, left: 24, right: 24),
              sliver: SliverToBoxAdapter(
                child: GestureDetector(
                  onTap: () {
                    routerMobile.push('/cambipoint-nuevo-tipo-cuenta');
                  },
                  child: InputTipoCuenta(
                    tipoCuenta: cambipointCtasBancariasState.tipoCuenta,
                    labelText: 'Tipo de cuenta',
                    onChangedTipoCuenta: (value) {},
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(top: 32, left: 24, right: 24),
              sliver: SliverToBoxAdapter(
                child: GestureDetector(
                  onTap: () {
                    routerMobile.push('/cambipoint-nuevo-tipo-moneda');
                  },
                  child: InputTipoMoneda(
                    tipoMoneda: cambipointCtasBancariasState.tipoMoneda,
                    labelText: 'Tipo de moneda',
                    onChangedTipoMoneda: (value) {},
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(top: 32, left: 24, right: 24),
              sliver: SliverToBoxAdapter(
                child: InputNroCuenta(
                  labelText: 'Nro. de cuenta',
                  nroCuenta: cambipointCtasBancariasState.nroCuenta,
                  readOnly: false,
                  onChangedNroCuenta: (value) {
                    ref
                        .read(cambipointCtasBancariasProvider.notifier)
                        .changeNroCuenta(value);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
