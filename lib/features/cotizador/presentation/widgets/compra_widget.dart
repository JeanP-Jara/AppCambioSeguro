import 'package:app_cambioseguro/core/constants/colors.dart';
import 'package:app_cambioseguro/features/cotizador/presentation/bloc/cotizador_bloc.dart';
import 'package:flutter/material.dart';

class CompraWidget extends StatelessWidget {
  final CotizadorLoaded state;
  final TextEditingController controller;
  final Function(String)? onChanged;
  final Function()? onTap;
  const CompraWidget({
    super.key, required this.state, this.onTap, required this.controller, this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(8),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: BoxBorder.all(
                          color: Kcolors.kPrimaryColors,),
                        ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(8),
                                  bottomLeft: Radius.circular(8),
                                ),
                                color: const Color.fromARGB(255, 238, 237, 237),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Text("Dolares"),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: const EdgeInsets.only(right: 16),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Column(                                         
                                    children: [
                                      Text("Envias"),
                                      Row(
                                        children: [
                                          Text("\$"),
                                          SizedBox(
                                            width: 100,
                                            child: TextField(
                                              controller: controller,
                                              keyboardType: TextInputType.number,
                                              onChanged: onChanged,        
                                              textAlign: TextAlign.center,                              
                                              decoration: InputDecoration(
                                                border: OutlineInputBorder(
                                                  borderRadius: BorderRadius.zero,
                                                  borderSide: BorderSide.none,             
                                                ),  
                                                isDense: true,
                                                contentPadding: EdgeInsets.zero,                                            
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(8),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: BoxBorder.all(color: Kcolors.kPrimaryColors,),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(8),
                                  bottomLeft: Radius.circular(8),
                                ),
                                color: const Color.fromARGB(255, 238, 237, 237),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Text("Soles"),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: const EdgeInsets.only(right: 16),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Column(
                                    children: [
                                      Text("Recibes"),
                                      Row(
                                        children: [
                                          Text("S/"),
                                          SizedBox(
                                            width: 100,
                                            child: Center(
                                              child: Text(
                                                (state.resultBuy).toStringAsFixed(2)),
                                              )
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(48),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Kcolors.kPrimaryColors,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Icon(
                        Icons.sync,
                        size: 40,
                        color: Colors.white,
                      ),
                  ),
                ),                              
              ),
            ],
          ),
        )
      ],
    );
  }
}