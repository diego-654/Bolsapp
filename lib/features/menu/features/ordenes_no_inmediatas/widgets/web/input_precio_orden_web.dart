import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/container_formulario2.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class InputPrecioOrdenWeb extends ConsumerStatefulWidget {
  const InputPrecioOrdenWeb({
    super.key,
    required this.ordenPrecio,
    required this.onChangedordenPrecio,
    this.labelText = 'Precio',
  });

  final String? ordenPrecio;
  final void Function(String value) onChangedordenPrecio;
  final String labelText;

  @override
  InputPrecioOrdenState createState() => InputPrecioOrdenState();
}

class InputPrecioOrdenState extends ConsumerState<InputPrecioOrdenWeb> {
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
            top: 5,
            bottom: (controller.value.text == '' && !hasFocus) ? 5 : 0,
          ),
          child: TextFormField(
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,3}')),
            ],
            onTapOutside: (event) {
              FocusManager.instance.primaryFocus?.unfocus();
            },
            keyboardType: TextInputType.number,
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
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColors.primarioLight,
                height: 14.4 / 12,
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
