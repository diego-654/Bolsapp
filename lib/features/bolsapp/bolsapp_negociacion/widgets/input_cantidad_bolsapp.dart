import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/container_formulario2.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class InputCantidadBolsapp extends ConsumerStatefulWidget {
  const InputCantidadBolsapp({
    super.key,
    required this.ordenCantidad,
    required this.onChangedordenCantidad,
    this.labelText = 'Cantidad',
  });

  final String? ordenCantidad;
  final void Function(String value) onChangedordenCantidad;
  final String labelText;

  @override
  InputCantidadBolsappState createState() => InputCantidadBolsappState();
}

class InputCantidadBolsappState extends ConsumerState<InputCantidadBolsapp> {
  final TextEditingController controller = TextEditingController();
  final focusNode = FocusNode();
  bool hasFocus = false;

  @override
  void initState() {
    super.initState();
    focusNode.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    setState(() {
      hasFocus = focusNode.hasFocus;
    });
  }

  void _handleTapOutside(PointerDownEvent event) {
    // Usar un método más controlado para quitar el foco
    if (focusNode.hasFocus) {
      focusNode.unfocus();
    }
  }

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    controller.value = controller.value.copyWith(
      text: widget.ordenCantidad,
      selection: TextSelection.collapsed(
        offset: controller.selection.end,
      ),
    );

    return ContainerFormulario2(
      hasFocus: hasFocus,
      completed: controller.value.text != '',
      child: Container(
        padding: const EdgeInsets.only(
          left: 16,
          right: 8,
        ),
        child: Container(
          padding: EdgeInsets.only(
            top: 15,
            bottom: (controller.value.text == '' && !hasFocus) ? 15 : 0,
          ),
          child: TextFormField(
            maxLength: 7,
            onTapOutside: _handleTapOutside,
            keyboardType: TextInputType.number,
            style: TextStyle(
              color: isDarkMode ? Colors.white : AppColors.primario300,
              fontSize: 16,
              fontWeight: FontWeight.w400,
              height: 1,
            ),
            controller: controller,
            onChanged: (value) {
              widget.onChangedordenCantidad(value);
            },
            decoration: InputDecoration(
              counterText: '',
              border: const OutlineInputBorder(borderSide: BorderSide.none),
              labelText: widget.labelText,
              labelStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.primarioLight,
                height: 16 / 16,
                leadingDistribution: TextLeadingDistribution.even,
              ),
              floatingLabelStyle: const TextStyle(
                color: AppColors.ctaC300,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
              contentPadding: EdgeInsetsDirectional.zero,
            ),
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            focusNode: focusNode,
          ),
        ),
      ),
    );
  }
}
