import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/breakpoints.dart';
import 'package:sab_bolsapp/features/external/login/widgets/container_formulario2.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/provider/poliza_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class InputPoliza extends ConsumerStatefulWidget {
  const InputPoliza({
    super.key,
    required this.value,
    required this.onChanged,
    this.labelText = 'Nro. Poliza',
  });

  final String value;
  final void Function(String value) onChanged;
  final String labelText;

  @override
  InputPolizaState createState() => InputPolizaState();
}

class InputPolizaState extends ConsumerState<InputPoliza> {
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
    final screen = MediaQuery.of(context).size;

    controller.value = controller.value.copyWith(
      text: widget.value,
      selection: TextSelection.collapsed(
        offset: controller.selection.end,
      ),
    );
    return ContainerFormulario2(
      height: screen.width > Breakpoints.mobile ? 46 : 50,
      backgroundColor: Colors.white,
      backgroundColorDark: Colors.white,
      hasFocus: hasFocus,
      completed: widget.value != '',
      padding: const EdgeInsets.only(
        left: 16,
        right: 8,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.only(
                top: screen.width > Breakpoints.mobile ? 12 : 15,
                bottom: (controller.value.text == '' && !hasFocus)
                    ? screen.width > Breakpoints.mobile
                        ? 12
                        : 15
                    : 0,
              ),
              child: TextFormField(
                keyboardType: TextInputType.number,
                onTapOutside: (event) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                style: const TextStyle(
                  color: AppColors.primario300,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  height: 1,
                ),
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
                controller: controller,
                onChanged: (value) {
                  widget.onChanged(value);
                },
                focusNode: focusNode,
              ),
            ),
          ),
          widget.value == ''
              ? Container(
                  width: 40,
                  height: 40,
                  padding: const EdgeInsets.only(
                    right: 8,
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/icons/search_lg.svg',
                      width: 24,
                      height: 24,
                      colorFilter: const ColorFilter.mode(
                        AppColors.primarioLight,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                )
              : SizedBox(
                  width: 40,
                  height: 40,
                  child: TextButton(
                    onPressed: () {
                      ref.read(polizasProvider.notifier).changeNumeroPoliza('');
                    },
                    style: TextButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: EdgeInsets.zero,
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        'assets/icons/x_circle_solid.svg',
                        width: 24,
                        height: 24,
                        colorFilter: ColorFilter.mode(
                          isDarkMode
                              ? AppColors.primario300
                              : AppColors.ctaC300,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
