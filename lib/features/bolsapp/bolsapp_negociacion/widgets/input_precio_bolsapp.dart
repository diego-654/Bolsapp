import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/container_formulario2.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class InputPrecioBolsapp extends ConsumerStatefulWidget {
  const InputPrecioBolsapp({
    super.key,
    required this.ordenPrecio,
    required this.onChangedordenPrecio,
    this.labelText = 'Precio',
    this.enable = true,
  });

  final String? ordenPrecio;
  final void Function(String value) onChangedordenPrecio;
  final String labelText;
  final bool enable;

  @override
  InputPrecioBolsappState createState() => InputPrecioBolsappState();
}

class InputPrecioBolsappState extends ConsumerState<InputPrecioBolsapp> {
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
      text: widget.ordenPrecio,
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
            enabled: widget.enable,
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,3}')),
            ],
            onTapOutside: _handleTapOutside,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: TextStyle(
              color: isDarkMode ? Colors.white : AppColors.primario300,
              fontSize: 16,
              fontWeight: FontWeight.w400,
              height: 1,
            ),
            controller: controller,
            onChanged: (value) {
              widget.onChangedordenPrecio(value);
            },
            decoration: InputDecoration(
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
            focusNode: focusNode,
          ),
        ),
      ),
    );
  }
}
