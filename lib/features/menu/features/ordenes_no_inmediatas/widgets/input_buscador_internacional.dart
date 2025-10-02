import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/providers/ordn_inme_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class InputBuscadorInternacional extends ConsumerStatefulWidget {
  const InputBuscadorInternacional({
    super.key,
    required this.valorBuscado,
    required this.onChangedValorBuscado,
    this.labelText = 'Buscador de valores internacionales',
  });

  final String valorBuscado;
  final void Function(String value) onChangedValorBuscado;
  final String labelText;

  @override
  InputBuscadorState createState() => InputBuscadorState();
}

class InputBuscadorState extends ConsumerState<InputBuscadorInternacional> {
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
    final ordnInmeState = ref.read(ordnInmeProvider);

    controller.value = controller.value.copyWith(
      text: widget.valorBuscado,
      selection: TextSelection.collapsed(
        offset: controller.selection.end,
      ),
    );

    return Container(
      padding: const EdgeInsets.only(
        left: 16,
        right: 12,
        top: 15,
        bottom: 15,
      ),
      height: 52,
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.transparent : AppColors.casiBlanco2,
        border: Border.all(
          color: hasFocus
              ? AppColors.ctaC300
              : controller.value.text != ''
                  ? isDarkMode
                      ? AppColors.primarioLight
                      : AppColors.primario300
                  : AppColors.primarioLight,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: SvgPicture.asset(
              'assets/icons/icon-flag-us.svg',
              height: 24,
              width: 24,
            ),
          ),
          Expanded(
            child: TextFormField(
              onTapOutside: (event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
              style: TextStyle(
                color: isDarkMode ? Colors.white : AppColors.primario300,
                fontSize: 16,
                fontWeight: FontWeight.w400,
                height: 18 / 15,
                leadingDistribution: TextLeadingDistribution.even,
              ),
              controller: controller,
              onChanged: (value) {
                widget.onChangedValorBuscado(value);
              },
              decoration: InputDecoration(
                border: const OutlineInputBorder(borderSide: BorderSide.none),
                hintText: widget.labelText,
                hintStyle: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: isDarkMode
                      ? AppColors.buscadorColorBlack
                      : AppColors.primarioLight,
                  height: 18 / 15,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
                contentPadding: EdgeInsetsDirectional.zero,
              ),
              focusNode: focusNode,
            ),
          ),
          if (ordnInmeState.valorBuscado != '')
            GestureDetector(
              onTap: () {
                ref.read(ordnInmeProvider.notifier).changeValorBuscado('');
              },
              child: SvgPicture.asset('assets/icons/x_circle_solid.svg',
                  width: 26,
                  height: 26,
                  colorFilter: ColorFilter.mode(
                      isDarkMode ? Colors.white : AppColors.ctaC300,
                      BlendMode.srcIn)),
            ),
        ],
      ),
    );
  }
}
