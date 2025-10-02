import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/container_formulario2.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class InputPassword extends ConsumerStatefulWidget {
  const InputPassword({
    super.key,
    required this.value,
    required this.onChanged,
    this.labelText = 'Contraseña',
  });

  final String value;
  final void Function(String value) onChanged;
  final String labelText;

  @override
  InputPasswordState createState() => InputPasswordState();
}

class InputPasswordState extends ConsumerState<InputPassword> {
  final TextEditingController controller = TextEditingController();
  bool cifrado = true;
  final focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    focusNode.addListener(() {
      setState(() {});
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
    final completed = widget.value != '';

    if (controller.value.text != widget.value) {
      controller.value = controller.value.copyWith(
        text: widget.value,
      );
    }

    return Container(
      constraints: const BoxConstraints(maxWidth: 450),
      child: ContainerFormulario2(
        hasFocus: focusNode.hasFocus,
        completed: completed,
        child: Container(
          padding: const EdgeInsets.only(
            left: 16,
            right: 4,
          ),
          width: 200,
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
                    style: TextStyle(
                      color: isDarkMode
                          ? AppColors.inputDarkPassword
                          : AppColors.primario300,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      height: 1,
                    ),
                    obscureText: cifrado,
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
              IconButton(
                onPressed: () {
                  setState(() {
                    cifrado = !cifrado;
                  });
                },
                icon: Icon(
                  cifrado
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: isDarkMode
                      ? completed
                          ? AppColors.white
                          : AppColors.primarioLight
                      : completed
                          ? AppColors.primario300
                          : AppColors.primarioLight,
                  size: 24,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
