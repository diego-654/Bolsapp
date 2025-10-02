import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/widgets/container_nueva_cuenta.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class InputNroCuenta extends ConsumerStatefulWidget {
  const InputNroCuenta({
    super.key,
    required this.nroCuenta,
    required this.onChangedNroCuenta,
    this.labelText = 'Ingresar texto',
    this.readOnly = false,
  });

  final String nroCuenta;
  final void Function(String value) onChangedNroCuenta;
  final String labelText;
  final bool readOnly;

  @override
  InputNroCuentaState createState() => InputNroCuentaState();
}

class InputNroCuentaState extends ConsumerState<InputNroCuenta> {
  final TextEditingController controller = TextEditingController();
  late TextInputType keyboardType;
  late List<TextInputFormatter> inputFormatters;
  final focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    setKeyboardAndFormatters();
    focusNode.addListener(() {
      setState(() {});
    });
  }

  void setKeyboardAndFormatters() {
    keyboardType = TextInputType.number;
    inputFormatters = [
      FilteringTextInputFormatter.digitsOnly,
      LengthLimitingTextInputFormatter(16),
      TextInputFormatter.withFunction(
        (oldValue, newValue) {
          final text = newValue.text.replaceAll(' ', '');
          final buffer = StringBuffer();
          for (int i = 0; i < text.length; i++) {
            if (i % 4 == 0 && i != 0) {
              buffer.write(' ');
            }
            buffer.write(text[i]);
          }
          final formattedText = buffer.toString();
          return TextEditingValue(
            text: formattedText,
            selection: TextSelection.collapsed(offset: formattedText.length),
          );
        },
      ),
    ];
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    if (controller.value.text != widget.nroCuenta) {
      controller.value = controller.value.copyWith(
        text: widget.nroCuenta,
      );
    }

    return ContainerNuevaCuenta(
      width: 165,
      height: 54,
      completed: controller.value.text != '',
      hasFocus: focusNode.hasFocus,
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
                  style: TextStyle(
                    color:
                        isDarkMode ? Colors.white : AppColors.greenBackground2,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Inter',
                    height: 18 / 16,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                  controller: controller,
                  onChanged: (value) {
                    widget.onChangedNroCuenta(value);
                  },
                  readOnly: widget.readOnly,
                  decoration: InputDecoration(
                    border:
                        const OutlineInputBorder(borderSide: BorderSide.none),
                    labelText: widget.labelText,
                    labelStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode
                          ? AppColors.green5
                          : AppColors.greenBackground2,
                      fontFamily: 'Inter',
                      height: 18 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                    floatingLabelStyle: const TextStyle(
                      color: AppColors.green10,
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                    ),
                    contentPadding: EdgeInsetsDirectional.zero,
                  ),
                  inputFormatters: inputFormatters,
                  focusNode: focusNode,
                ),
              ),
            ),
            SvgPicture.asset(
              'assets/icons/nro_cuenta.svg',
              width: 20,
              height: 14,
              colorFilter: ColorFilter.mode(
                isDarkMode ? AppColors.green9 : AppColors.greenBackground2,
                BlendMode.srcIn,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
