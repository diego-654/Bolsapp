import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/container_formulario2.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/provider/poliza_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class InputOrdVig extends ConsumerStatefulWidget {
  const InputOrdVig({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final String value;
  final void Function(String value) onChanged;

  @override
  InputOrdVigState createState() => InputOrdVigState();
}

class InputOrdVigState extends ConsumerState<InputOrdVig> {
  final TextEditingController controller = TextEditingController();
  final focusNode = FocusNode();
  bool hasFocus = false;
  String labelText = 'Buscar el valor de tu orden ';

  @override
  void initState() {
    super.initState();
    focusNode.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    setState(() {
      hasFocus = focusNode.hasFocus;
      if (focusNode.hasFocus) {
        labelText = 'Valor de orden';
      } else {
        labelText = 'Buscar el valor de tu orden ';
      }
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
      text: widget.value,
      selection: TextSelection.collapsed(
        offset: controller.selection.end,
      ),
    );
    return ContainerFormulario2(
      hasFocus: hasFocus,
      completed: widget.value != '',
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10), color: Colors.white),
        padding: const EdgeInsets.only(
          left: 16,
          right: 16,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              width: 8,
            ),
            Expanded(
              child: Container(
                padding: EdgeInsets.only(
                  top: 15,
                  bottom: (controller.value.text == '' && !hasFocus) ? 15 : 0,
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
                    border:
                        const OutlineInputBorder(borderSide: BorderSide.none),
                    labelText: labelText,
                    labelStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primarioLight,
                      height: 16.8 / 14,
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
                ? SvgPicture.asset('assets/icons/search_lg.svg',
                    width: 24,
                    height: 24,
                    colorFilter: const ColorFilter.mode(
                        AppColors.primarioLight, BlendMode.srcIn))
                : GestureDetector(
                    onTap: () {
                      ref.read(polizasProvider.notifier).changeNumeroPoliza('');
                    },
                    child: SvgPicture.asset('assets/icons/x_circle_solid.svg',
                        width: 24,
                        height: 24,
                        colorFilter: ColorFilter.mode(
                            isDarkMode
                                ? Colors.white
                                : AppColors.ctaC300,
                            BlendMode.srcIn)),
                  ),
          ],
        ),
      ),
    );
  }
}
