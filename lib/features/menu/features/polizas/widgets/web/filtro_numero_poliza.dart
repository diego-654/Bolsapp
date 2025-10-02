import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/provider/poliza_provider.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/widgets/input_poliza.dart';

class FiltroNumeroPolizaWeb extends ConsumerWidget {
  const FiltroNumeroPolizaWeb({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final polizasState = ref.watch(polizasProvider);

    return Container(
      padding: const EdgeInsets.only(
        left: 16,
        right: 16,
      ),
      color: AppColors.primarioDark,
      width: double.infinity,
      height: 74,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 574,
            child: InputPoliza(
              value: polizasState.numeroPoliza,
              onChanged: (value) {
                ref.read(polizasProvider.notifier).changeNumeroPoliza(value);
              },
            ),
          ),
          const SizedBox(
            width: 13,
          ),
          SizedBox(
            height: 46,
            child: TextButton(
              onPressed: () async {
                ref
                    .read(polizasProvider.notifier)
                    .changeFiltroPoliza(EnumFiltroPoliza.todos);
              },
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Cancelar',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  height: 16 / 16,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
