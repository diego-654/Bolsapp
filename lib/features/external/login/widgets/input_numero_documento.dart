import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/container_formulario2.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class InputNumeroDocumento extends ConsumerStatefulWidget {
  const InputNumeroDocumento({
    super.key,
    required this.numeroDocumento,
    required this.onChangedNumeroDocumento,
    this.check = false,
    this.readOnly = false,
    this.codigoTipoDocumento = "0",  // Nueva propiedad
  });

  final String numeroDocumento;
  final void Function(String value) onChangedNumeroDocumento;
  final bool check;
  final bool readOnly;
  final String codigoTipoDocumento;  // Recibimos el código del tipo de documento


  @override
  InputNumeroDocumentoState createState() => InputNumeroDocumentoState();

}

class InputNumeroDocumentoState extends ConsumerState<InputNumeroDocumento> {
  final TextEditingController controller = TextEditingController();
  final focusNode = FocusNode();
  late TextInputType keyboardType;
  late List<TextInputFormatter> inputFormatters;

  @override
  void initState() {
    super.initState();
    setKeyboardAndFormatters(widget.codigoTipoDocumento);
    focusNode.addListener(() {
      setState(() {});

    });

  }
  @override
  void didUpdateWidget(InputNumeroDocumento oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.codigoTipoDocumento != widget.codigoTipoDocumento) {
      setKeyboardAndFormatters(widget.codigoTipoDocumento);
      // Actualiza el valor del controlador si el tipo de documento cambia
      controller.text = widget.numeroDocumento;
    }
  }

  void setKeyboardAndFormatters(String code) {
    switch (code) {
      case '1':
        // // print('entro a number 1 ');
        keyboardType = TextInputType.number;
        inputFormatters =  [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(8),
        ];
        break;
      case '2':
      case '4':
        // // print('entro a texto 2-4 ');
        keyboardType = TextInputType.text;
        inputFormatters = [LengthLimitingTextInputFormatter(20)];
        break;
      case '3':
      case '5':
      case '8':
        // // print('entro a texto 3-5-8 ');
        keyboardType = TextInputType.text;
        inputFormatters = [
         // FilteringTextInputFormatter.allow(RegExp(r'^[a-zA-Z0-9]*$')),
          LengthLimitingTextInputFormatter(15)];
        break;
      default:
        // // print('entro a number default selecionado ');
        keyboardType = TextInputType.number;
        inputFormatters =  [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(8),
        ];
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
    if (controller.value.text != widget.numeroDocumento) {
      controller.value = controller.value.copyWith(
        text: widget.numeroDocumento,
      );
    }

    return ContainerFormulario2(
      hasFocus: focusNode.hasFocus,
      completed: controller.value.text != '',
      child: Container(
        padding: const EdgeInsets.only(
          left: 16,
          right: 16,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Container(
                padding: EdgeInsets.only(
                  top: 15,
                  bottom: (controller.value.text == '' && !focusNode.hasFocus)
                      ? 15
                      : 0,
                ),
                child: TextFormField(
                  onTapOutside: (event) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  keyboardType: keyboardType,
                  //keyboardType: TextInputType.number,
                  style: TextStyle(
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    height: 1,
                  ),
                  controller: controller,
                  onChanged: (value) {
                    widget.onChangedNumeroDocumento(value);
                  },
                  readOnly: widget.readOnly,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(borderSide: BorderSide.none),
                    labelText: 'Nro de documento',
                    labelStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primarioLight,
                      height: 16 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                    floatingLabelStyle: TextStyle(
                      color: AppColors.ctaC300,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                    contentPadding: EdgeInsetsDirectional.zero,
                  ),
                  //inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  inputFormatters: inputFormatters,
                  focusNode: focusNode,
                ),
              ),
            ),
            if (widget.check)
              const Icon(
                Icons.check_circle,
                color: AppColors.estadoExito,
              ),
          ],
        ),
      ),
    );
  }
}
