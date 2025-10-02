import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/providers/cambipoint_cambiar_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/app_bar_cambipoint.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_button.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CambipointExitoOperacionScreen extends ConsumerStatefulWidget {
  const CambipointExitoOperacionScreen({super.key});

  @override
  CambipointExitoOperacionScreenState createState() =>
      CambipointExitoOperacionScreenState();
}

class CambipointExitoOperacionScreenState
    extends ConsumerState<CambipointExitoOperacionScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(cambipointCambiarProvider.notifier).stopTimer();
      // ref.read(cambipointCambiarProvider.notifier).initData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final cambipointCambiarState = ref.watch(cambipointCambiarProvider);
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        context.go('/cambipoint-cambiar');
      },
      child: Scaffold(
        appBar: const AppBarCambipoint(),
        body: Container(
          decoration: BoxDecoration(
            color: isDarkMode ? AppColors.greenBackground : Colors.white,
          ),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.only(
                      left: 24, right: 24, top: 48, bottom: 47),
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/exito-cash.svg',
                        height: 114,
                        width: 114,
                      ),
                      const SizedBox(height: 58),
                      Text(
                        'Operación enviada\ncon éxito.',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Inter',
                          color: isDarkMode
                              ? Colors.white
                              : AppColors.greenBackground2,
                          height: 26 / 24,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      RichText(
                        text: TextSpan(
                          text:
                              'Luego de validada y procesada la operación tendrás\n',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'Inter',
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.greenBackground2,
                            height: 19.2 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                          children: [
                            TextSpan(
                              text:
                                  '${cambipointCambiarState.operacion?.transactionType == 'COMPRA' ? 'S/' : '\$'} ${cambipointCambiarState.operacion?.remunerationAmount}',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                fontFamily: 'Inter',
                                color: isDarkMode
                                    ? AppColors.green1
                                    : AppColors.green10,
                                height: 19.2 / 16,
                                leadingDistribution:
                                    TextLeadingDistribution.even,
                              ),
                            ),
                            TextSpan(
                              text: ' en tu cuenta bancaria.',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                fontFamily: 'Inter',
                                color: isDarkMode
                                    ? Colors.white
                                    : AppColors.greenBackground2,
                                height: 19.2 / 16,
                                leadingDistribution:
                                    TextLeadingDistribution.even,
                              ),
                            ),
                          ],
                        ),
                        maxLines: 10,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 40),
                      CustomButton(
                        text: 'VER ESTADO DE OPERACIÓN',
                        onTap: () async {
                            await ref.read(cambipointCambiarProvider.notifier).changeNuevaOperacion(true);
                          context.go('/cambipoint-operaciones');
                        },
                        radius: 8,
                        height: 58,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      const SizedBox(height: 32),
                      Center(
                        child: GestureDetector(
                          onTap: () {
                            context.go('/cambipoint-cambiar');
                          },
                          child: Text(
                            'HACER NUEVA OPERACIÓN',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Inter',
                              color: isDarkMode
                                  ? AppColors.green1
                                  : AppColors.greenBackground2,
                              height: 18 / 16,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 42),
                      GestureDetector(
                        onTap: () {
                          ref
                              .read(cambipointCambiarProvider.notifier)
                              .toggleFavorite();
                        },
                        child: Container(
                          width: 366,
                          height: 90,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isDarkMode
                                  ? AppColors.green1
                                  : AppColors.green3,
                            ),
                            color: isDarkMode
                                ? AppColors.greenBackground
                                : Colors.white,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: isDarkMode
                                      ? AppColors.greenBackgroundPopup
                                      : AppColors.green22,
                                ),
                                padding: const EdgeInsets.all(9),
                                child: SvgPicture.asset(
                                  'assets/icons/heart-icon.svg',
                                  width: 23,
                                  height: 21,
                                  colorFilter: ColorFilter.mode(
                                    isDarkMode
                                        ? AppColors.green14
                                        : AppColors.green23,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 18),
                              Text(
                                'Agregar a favoritos la\noperación realizada.',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontFamily: 'Inter',
                                  fontWeight: isDarkMode
                                      ? FontWeight.w400
                                      : FontWeight.w500,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.greenBackground2,
                                  height: 18 / 16,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                              const Spacer(),
                              Container(
                                width: 26,
                                height: 26,
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(13),
                                  border: Border.all(
                                    // color: AppColors.green23,
                                    color: isDarkMode
                                        ? cambipointCambiarState
                                                    .operacion?.favoriteFlag ==
                                                "1"
                                            ? AppColors.green1
                                            : AppColors.green5
                                        : cambipointCambiarState
                                                    .operacion!.favoriteFlag ==
                                                "1"
                                            ? AppColors.green1
                                            : AppColors.green23,
                                  ),
                                  color: isDarkMode
                                      ? AppColors.greenBackground
                                      : Colors.white,
                                ),
                                child: cambipointCambiarState
                                            .operacion?.favoriteFlag ==
                                        "1"
                                    ? Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(13),
                                          color: AppColors.green1,
                                        ),
                                      )
                                    : null,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
