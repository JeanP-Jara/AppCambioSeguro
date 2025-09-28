import 'package:app_cambioseguro/config/dependecies.dart';
import 'package:app_cambioseguro/core/constants/colors.dart';
import 'package:app_cambioseguro/features/cotizador/presentation/bloc/cotizador_bloc.dart';
import 'package:app_cambioseguro/features/cotizador/presentation/widgets/compra_widget.dart';
import 'package:app_cambioseguro/features/cotizador/presentation/widgets/venta_widget.dart';
import 'package:app_cambioseguro/shared/presentation/widgets/drawer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CotizadorView extends StatelessWidget {
  const CotizadorView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CotizadorBloc>(),
      child: CotizadorPage(),
    );
  }
}

class CotizadorPage extends StatefulWidget {
  const CotizadorPage({super.key});

  @override
  State<CotizadorPage> createState() => _CotizadorPageState();
}

class _CotizadorPageState extends State<CotizadorPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    context.read<CotizadorBloc>().add(LoadExchangeRate());
    final amount = double.tryParse(_controller.text) ?? 0;
    context.read<CotizadorBloc>().add(AmountChanged(amount));
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _goToTab(int index) {
    _tabController.animateTo(index);
  }

  @override
  Widget build(BuildContext context) {
    _controller.text = "1000";
    return Scaffold(
      backgroundColor: Kcolors.kPrimaryColors,
      appBar: AppBar(
        title: Center(
          child: Text(
            "cambioseguro.com",
            style: TextStyle(fontSize: 14),
          ),
        ),
        backgroundColor: Color(0xFF35373a),
        foregroundColor: Colors.white,
      ),
      drawer: DrawerWidget(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Column(
              children: [
                Text(
                  "El mejor",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 24,
                  ),
                ),
                Text(
                  "tipo de cambio",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 24,
                  ),
                ),
                Text(
                  "para cambiar dólares y soles",
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
                Text(
                  "online en Perú",
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ],
            ),
          ),
          BlocBuilder<CotizadorBloc, CotizadorState>(
            builder: (context, state) {
              if (state is CotizadorLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is CotizadorError) {
                return Center(child: Text(state.message));
              } else if (state is CotizadorLoaded) {
                return Container(
                  color: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Column(
                    children: [
                      TabBar(
                        controller: _tabController,
                        tabs: [
                          Tab(
                            child: Column(
                              children: [
                                Text("Dolar compra"),
                                Text("${state.exchangeRate.purchasePrice}"),
                              ],
                            ),
                          ),
                          Tab(
                            child: Column(
                              children: [
                                Text("Dolar venta"),
                                Text("${state.exchangeRate.salePrice}"),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 200,
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            CompraWidget(
                              state: state,
                              onTap: () {
                                _goToTab(1);
                              },
                              controller: _controller,
                              onChanged: (value) {
                                final amount = double.tryParse(value) ?? 0;
                                context.read<CotizadorBloc>().add(
                                  AmountChanged(amount),
                                );
                              },
                            ),
                            VentaWidget(
                              state: state,
                              onTap: () {
                                _goToTab(0);
                              },
                              controller: _controller,
                              onChanged: (value) {
                                final amount = double.tryParse(value) ?? 0;
                                context.read<CotizadorBloc>().add(
                                  AmountChanged(amount),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 36),
                        child: InkWell(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Kcolors.kPrimaryColors,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                child: Text(
                                  "Iniciar Operación",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }
              return Center(child: CircularProgressIndicator());
            },
          ),
        ],
      ),
    );
  }
}
