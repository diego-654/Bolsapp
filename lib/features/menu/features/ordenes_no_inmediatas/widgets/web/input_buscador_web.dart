import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class InputBuscadorWeb extends ConsumerStatefulWidget {
  const InputBuscadorWeb({
    super.key,
    required this.valorBuscado,
    required this.onChangedValorBuscado,
    this.labelText = 'Buscador de valores',
  });

  final String valorBuscado;
  final void Function(String value) onChangedValorBuscado;
  final String labelText;

  @override
  InputBuscadorWebState createState() => InputBuscadorWebState();
}

class InputBuscadorWebState extends ConsumerState<InputBuscadorWeb> {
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
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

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
      ),
      height: 42,
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.cardDark : AppColors.griseslight,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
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
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: isDarkMode
                      ? AppColors.primarioLight
                      : AppColors.secundariosSec09,
                  height: 16.8 / 14,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
                contentPadding: EdgeInsetsDirectional.zero,
              ),
              focusNode: focusNode,
            ),
          ),
          GestureDetector(
            onTap: () {},
            child: SvgPicture.asset('assets/icons/search_lg.svg',
                width: 22,
                height: 22,
                colorFilter: ColorFilter.mode(
                    isDarkMode
                        ? AppColors.primarioLight
                        : AppColors.secundariosSec09,
                    BlendMode.srcIn)),
          ),
        ],
      ),
    );
  }
}
