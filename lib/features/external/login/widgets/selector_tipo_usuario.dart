import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/providers/login_provider.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class SelectorTipoUsuario extends ConsumerWidget {
  const SelectorTipoUsuario({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    Color textoSeleccionado =
        isDarkMode ? AppColors.secundariosSec03 : AppColors.primario300;
    Color textoNoSeleccionado =
        isDarkMode ? AppColors.plomo9 : AppColors.textNoSeleccionado;
    Color lineaSeleccionado =
        isDarkMode ? AppColors.secundariosSec03 : AppColors.ctaC300;
    Color lineaNoSeleccionado =
        isDarkMode ? AppColors.plomo9 : AppColors.textNoSeleccionado;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        PersonaButton(
          textoSeleccionado: textoSeleccionado,
          textoNoSeleccionado: textoNoSeleccionado,
          lineaSeleccionado: lineaSeleccionado,
          lineaNoSeleccionado: lineaNoSeleccionado,
        ),
        Container(
          height: 45,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: lineaSeleccionado,
                width: 2,
              ),
            ),
          ),
          child: Center(
            child: Container(
              height: 24,
              width: 1,
              color: isDarkMode
                  ? AppColors.secundariosSec03
                  : AppColors.primario300,
            ),
          ),
        ),
        EmpresaButton(
          textoSeleccionado: textoSeleccionado,
          textoNoSeleccionado: textoNoSeleccionado,
          lineaSeleccionado: lineaSeleccionado,
          lineaNoSeleccionado: lineaNoSeleccionado,
        ),
      ],
    );
  }
}

class PersonaButton extends ConsumerWidget {
  const PersonaButton({
    super.key,
    required this.textoSeleccionado,
    required this.textoNoSeleccionado,
    required this.lineaSeleccionado,
    required this.lineaNoSeleccionado,
  });
  final Color textoSeleccionado;
  final Color textoNoSeleccionado;
  final Color lineaSeleccionado;
  final Color lineaNoSeleccionado;
  @override
  Widget build(BuildContext context, ref) {
    final loginState = ref.watch(loginProvider);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          ref
              .read(loginProvider.notifier)
              .changeTipoUsuario(TipoUsuario.persona);
        },
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: (loginState.tipoUsuario == TipoUsuario.persona)
                    ? lineaSeleccionado
                    : lineaNoSeleccionado,
                width: 2.0,
              ),
            ),
          ),
          height: 45,
          width: 142,
          child: Center(
            child: Text(
              'Persona',
              style: TextStyle(
                fontSize: 16,
                fontWeight: (loginState.tipoUsuario == TipoUsuario.persona)
                    ? FontWeight.w700
                    : FontWeight.w500,
                color: (loginState.tipoUsuario == TipoUsuario.persona)
                    ? textoSeleccionado
                    : textoNoSeleccionado,
                height: 16 / 16,
                leadingDistribution: TextLeadingDistribution.even,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class EmpresaButton extends ConsumerWidget {
  const EmpresaButton({
    super.key,
    required this.textoSeleccionado,
    required this.textoNoSeleccionado,
    required this.lineaSeleccionado,
    required this.lineaNoSeleccionado,
  });

  final Color textoSeleccionado;
  final Color textoNoSeleccionado;
  final Color lineaSeleccionado;
  final Color lineaNoSeleccionado;

  @override
  Widget build(BuildContext context, ref) {
    final loginState = ref.watch(loginProvider);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          ref
              .read(loginProvider.notifier)
              .changeTipoUsuario(TipoUsuario.empresa);
        },
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: (loginState.tipoUsuario == TipoUsuario.empresa)
                    ? lineaSeleccionado
                    : lineaNoSeleccionado,
                width: 2.0,
              ),
            ),
          ),
          height: 45,
          width: 142,
          child: Center(
            child: Text(
              'Empresa',
              style: TextStyle(
                fontSize: 16,
                fontWeight: (loginState.tipoUsuario == TipoUsuario.empresa)
                    ? FontWeight.w700
                    : FontWeight.w500,
                color: (loginState.tipoUsuario == TipoUsuario.empresa)
                    ? textoSeleccionado
                    : textoNoSeleccionado,
                height: 16 / 16,
                leadingDistribution: TextLeadingDistribution.even,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
