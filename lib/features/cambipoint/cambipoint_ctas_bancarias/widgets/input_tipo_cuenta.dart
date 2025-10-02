import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/widgets/container_nueva_cuenta.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class InputTipoCuenta extends ConsumerStatefulWidget {
  const InputTipoCuenta({
    super.key,
    required this.tipoCuenta,
    required this.onChangedTipoCuenta,
    this.labelText = 'Ingresar texto',
    this.readOnly = true,
  });

  final String tipoCuenta;
  final void Function(String value) onChangedTipoCuenta;
  final String labelText;
  final bool readOnly;

  @override
  InputTipoCuentaState createState() => InputTipoCuentaState();
}

class InputTipoCuentaState extends ConsumerState<InputTipoCuenta> {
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
    keyboardType = TextInputType.text;
    inputFormatters = [
      
    ];
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    if (controller.value.text != widget.tipoCuenta) {
      controller.value = controller.value.copyWith(
        text: widget.tipoCuenta,
      );
    }

    return ContainerNuevaCuenta(
      width: 165,
      height: 58,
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
                  enabled: false,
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
                    widget.onChangedTipoCuenta(value);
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
            SizedBox(
              width: 24,
              height: 24,
              child: SvgPicture.asset(
                'assets/icons/arrow_down.svg',
                width: 6,
                height: 12,
                colorFilter: ColorFilter.mode(
                  isDarkMode ? AppColors.green9 : AppColors.greenBackground2,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
