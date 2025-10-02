import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/widgets/container_fecha_input.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class InputFecha extends ConsumerStatefulWidget {
  const InputFecha({
    super.key,
    required this.fecha,
    required this.onChangedFecha,
    this.labelText = 'Ingresar texto',
    this.readOnly = true,
  });

  final String fecha;
  final void Function(String value) onChangedFecha;
  final String labelText;
  final bool readOnly;

  @override
  InputFechaState createState() => InputFechaState();
}

class InputFechaState extends ConsumerState<InputFecha> {
  final TextEditingController controller = TextEditingController();
  late TextInputType keyboardType;
  late List<TextInputFormatter> inputFormatters;

  @override
  void initState() {
    super.initState();
    setKeyboardAndFormatters();
  }

  void setKeyboardAndFormatters() {
    keyboardType = TextInputType.datetime;
    inputFormatters = [
      FilteringTextInputFormatter.digitsOnly,
      LengthLimitingTextInputFormatter(6),
      TextInputFormatter.withFunction(
        (oldValue, newValue) {
          final text = newValue.text;
          if (text.length <= 2) {
            return newValue;
          } else if (text.length <= 4) {
            return newValue.copyWith(
              text: '${text.substring(0, 2)} / ${text.substring(2)}',
              selection:
                  TextSelection.collapsed(offset: newValue.selection.end + 3),
            );
          } else if (text.length <= 8) {
            return newValue.copyWith(
              text:
                  '${text.substring(0, 2)} / ${text.substring(2, 4)} / ${text.substring(4)}',
              selection:
                  TextSelection.collapsed(offset: newValue.selection.end + 6),
            );
          }
          return oldValue;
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
    if (controller.value.text != widget.fecha) {
      controller.value = controller.value.copyWith(
        text: widget.fecha,
      );
    }

    return ContainerFechaInput(
      width: 165,
      height: 54,
      backgroundColor: Colors.white,
      backgroundColorDark: AppColors.greenBackground,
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
                  top: controller.value.text != '' ? 8 : 15,
                  bottom: controller.value.text == '' ? 15 : 0,
                ),
                child: TextFormField(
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
                    widget.onChangedFecha(value);
                  },
                  readOnly: widget.readOnly,
                  enabled: false, // Deshabilitar el campo de texto
                  decoration: InputDecoration(
                    border:
                        const OutlineInputBorder(borderSide: BorderSide.none),
                    labelText: widget.labelText,
                    labelStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                      color: isDarkMode
                          ? AppColors.green5
                          : AppColors.greenBackground2,
                      height: 18 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                    floatingLabelStyle: const TextStyle(
                      color: Colors.transparent,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                    ),
                    contentPadding: EdgeInsetsDirectional.zero,
                  ),
                  inputFormatters: inputFormatters,
                ),
              ),
            ),
            SvgPicture.asset(
              'assets/icons/fecha-icon.svg',
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(
                controller.value.text == ''
                    ? isDarkMode
                        ? AppColors.green14
                        : AppColors.greenBackground2
                    : AppColors.green10,
                BlendMode.srcIn,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
