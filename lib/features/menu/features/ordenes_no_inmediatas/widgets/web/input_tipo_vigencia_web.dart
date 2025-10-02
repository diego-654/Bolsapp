import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/container_formulario2.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class InputTipoVigenciaWeb extends ConsumerStatefulWidget {
  const InputTipoVigenciaWeb({
    super.key,
    required this.tipoVigencia,
    required this.function,
    this.labelText = 'Vigencia',
  });

  final String tipoVigencia;
  final Function function;
  final String labelText;

  @override
  InputTipoVigenciaState createState() => InputTipoVigenciaState();
}

class InputTipoVigenciaState extends ConsumerState<InputTipoVigenciaWeb> {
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
      text: widget.tipoVigencia,
      selection: TextSelection.collapsed(
        offset: controller.selection.end,
      ),
    );

    return GestureDetector(
      onTap: () {
        widget.function();
      },
      child: ContainerFormulario2(
        hasFocus: hasFocus,
        completed: controller.value.text != '',
        child: Container(
          padding: const EdgeInsets.only(
            left: 8,
            right: 8,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.only(
                    top: 5,
                    bottom: (controller.value.text == '' && !hasFocus) ? 5 : 0,
                  ),
                  child: TextFormField(
                    enabled: false,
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
                    decoration: InputDecoration(
                      border:
                          const OutlineInputBorder(borderSide: BorderSide.none),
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
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    focusNode: focusNode,
                  ),
                ),
              ),
              SvgPicture.asset('assets/icons/arrow_down.svg',
                  height: 20,
                  width: 18.54,
                  colorFilter: ColorFilter.mode(
                      isDarkMode
                          ? AppColors.secundariosSec08
                          : AppColors.primarioLight,
                      BlendMode.srcIn))
            ],
          ),
        ),
      ),
    );
  }
}
