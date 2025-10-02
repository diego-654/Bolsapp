import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/container_formulario2.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class InputInfo extends ConsumerStatefulWidget {
  const InputInfo({
    super.key,
    required this.value,
    required this.onChanged,
    required this.labelText,
    this.check = false,
    this.readOnly = false,
    this.fontSize = 16,
  });

  final String value;
  final void Function(String value) onChanged;
  final String labelText;
  final bool check;
  final bool readOnly;
  final double fontSize;

  @override
  InputInfoState createState() => InputInfoState();
}

class InputInfoState extends ConsumerState<InputInfo> {
  final TextEditingController controller = TextEditingController();
  bool cifrado = true;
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
      text: widget.value,
      selection: TextSelection.collapsed(
        offset: controller.selection.end,
      ),
    );
    return ContainerFormulario2(
      hasFocus: hasFocus,
      completed: widget.value != '',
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
                  bottom: (controller.value.text == '' && !hasFocus) ? 15 : 0,
                ),
                child: TextFormField(
                  onTapOutside: (event) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  style: TextStyle(
                    color: hasFocus
                        ? AppColors.ctaC300
                        : isDarkMode
                            ? Colors.white
                            : AppColors.primario300,
                    fontSize: widget.fontSize,
                    fontWeight: FontWeight.w400,
                    height: 1,
                  ),
                  readOnly: widget.readOnly,
                  maxLines: null, // Establecer maxLines en 1
                  decoration: InputDecoration(
                    border:
                        const OutlineInputBorder(borderSide: BorderSide.none),
                    labelText: widget.labelText,
                    labelStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primarioLight,
                      height: 16 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                    floatingLabelStyle: TextStyle(
                      color: isDarkMode
                          ? AppColors.coloresBolsapp01
                          : AppColors.ctaC300,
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
