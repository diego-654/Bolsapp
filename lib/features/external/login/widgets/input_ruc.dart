import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/container_formulario2.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class InputRuc extends ConsumerStatefulWidget {
  const InputRuc({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final String value;
  final void Function(String value) onChanged;

  @override
  InputRucState createState() => InputRucState();
}

class InputRucState extends ConsumerState<InputRuc> {
  final TextEditingController controller = TextEditingController();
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

    if (controller.value.text != widget.value) {
      controller.value = controller.value.copyWith(
        text: widget.value,
      );
    }

    return ContainerFormulario2(
      hasFocus: focusNode.hasFocus,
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
                  bottom: (controller.value.text == '' && !focusNode.hasFocus)
                      ? 15
                      : 0,
                ),
                child: TextFormField(
                  onTapOutside: (event) {
                    focusNode.unfocus();
                  },
                  keyboardType: TextInputType.text,
                  style: TextStyle(
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    height: 1,
                  ),
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(borderSide: BorderSide.none),
                    labelText: 'RUC',
                    labelStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primarioLight,
                      height: 16 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                    floatingLabelStyle: TextStyle(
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
          ],
        ),
      ),
    );
  }
}
