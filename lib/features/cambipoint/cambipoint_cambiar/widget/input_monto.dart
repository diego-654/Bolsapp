import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/container_monto_input.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class InputMonto extends ConsumerStatefulWidget {
  const InputMonto({
    super.key,
    required this.monto,
    required this.onChangedMonto,
    this.labelText = '',
    this.readOnly = false,
    this.width = 165,
  });

  final String monto;
  final void Function(String value) onChangedMonto;
  final String labelText;
  final bool readOnly;
  final double width;

  @override
  InputMontoState createState() => InputMontoState();

  bool get hasChanged => createState().hasChanged;
}

class InputMontoState extends ConsumerState<InputMonto> {
  final TextEditingController controller = TextEditingController();
  late TextInputType keyboardType;
  late List<TextInputFormatter> inputFormatters;
  bool _hasChanged = false;

  @override
  void initState() {
    super.initState();
    setKeyboardAndFormatters();
  }

  void setKeyboardAndFormatters() {
    keyboardType = const TextInputType.numberWithOptions(decimal: true);
    inputFormatters = [
      FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
    ];
  }

  bool get hasChanged => _hasChanged;

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    if (controller.value.text != widget.monto) {
      controller.value = controller.value.copyWith(
        text: widget.monto,
      );
    }

    return ContainerMontoInput(
      width: widget.width,
      height: 40,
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
                  bottom: controller.value.text == '' ? 15 : 0,
                ),
                child: TextFormField(
                  textAlign: TextAlign.right,
                  keyboardType: keyboardType,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Inter',
                    height: 18 / 16,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                  controller: controller,
                  onChanged: (value) {
                    widget.onChangedMonto(value);
                    _hasChanged = true;
                  },
                  onTapOutside: (event) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  readOnly: widget.readOnly,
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
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                    ),
                    contentPadding: EdgeInsetsDirectional.zero,
                  ),
                  inputFormatters: inputFormatters,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
