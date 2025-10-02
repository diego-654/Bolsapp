import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_international_deetail_provider.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/valor_card_bolsapp_internacional.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/input_buscador_internacional.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class BolsappBuscadorInternationalScreen extends ConsumerStatefulWidget {
  const BolsappBuscadorInternationalScreen({super.key});

  @override
  BolsappBuscadorScreenInternationalState createState() =>
      BolsappBuscadorScreenInternationalState();
}

class BolsappBuscadorScreenInternationalState
    extends ConsumerState<BolsappBuscadorInternationalScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(bolsappNegProvider2.notifier).initDataBuscador();
      ref.invalidate(internationalDetailsCacheProvider);
      _loadInitialData();
    });

    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadInitialData() async {
    await ref
        .read(bolsappNegProvider2.notifier)
        .getListadoValoresBolsappInternational();
  }

  Future<void> _loadMoreData() async {
    if (!_isLoading) {
      setState(() {
        _isLoading = true;
      });
      // Cargar más datos
      await ref.read(bolsappNegProvider2.notifier).loadMoreData();

      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 300) {
      _loadMoreData();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final bolsappNegState = ref.watch(bolsappNegProvider2);

    return Scaffold(
      appBar: CustomMenuBar(
        text: 'Buscador internacional',
        onBack: () {
          context.pop();
        },
      ),
      backgroundColor: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.only(
                  left: 20, right: 20, top: 24, bottom: 24),
              child: Column(
                children: [
                  InputBuscadorInternacional(
                    valorBuscado: bolsappNegState.valorBuscadoInternational,
                    onChangedValorBuscado: (valorBuscado) {
                      ref
                          .read(bolsappNegProvider2.notifier)
                          .changeValorBuscadoInternational(valorBuscado);
                    },
                  )
                ],
              ),
            ),
          ),
          SliverList.builder(
            itemBuilder: (context, index) {
              return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ValorCardBolsappInternacional(
                  location: () {
                    ref
                        .read(bolsappNegProvider2.notifier)
                        .changeValorNegociacionInternational(
                            bolsappNegState.valoresInternational[index]);
                    context.push(
                        '/bolsapp-compra-venta-internacional/detalle-valor-internacional');
                  },
                  valorInternational:
                      bolsappNegState.valoresInternational[index],
                ),
              );
            },
            itemCount: bolsappNegState.valoresInternational.length,
          ),
          if (_isLoading)
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                alignment: Alignment.center,
                child: const CircularProgressIndicator(
                  valueColor:
                      AlwaysStoppedAnimation<Color>(AppColors.tabsBolsapp),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
