import 'dart:math';

import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:imc/widgets/imc_gauge.dart';
import 'package:intl/intl.dart';

class ImcSetstatePage extends StatefulWidget {
  const ImcSetstatePage({super.key});

  @override
  State<ImcSetstatePage> createState() =>
      _ImcSetstatePageState();
}

class _ImcSetstatePageState
    extends State<ImcSetstatePage> {
  final pesoEditingController =
      TextEditingController();
  final alturaEditingController =
      TextEditingController();
  final formkey = GlobalKey<FormState>();
  double imc = 0.0;
  String imcTexto = '';

  Future<void> _calcularIMC({
    required double peso,
    required double altura,
  }) async {
    setState(() {
      imc = 0.0;
      imcTexto = '';
    });

    await Future.delayed(Duration(seconds: 2));

    setState(() {
      imc = peso / pow(altura, 2);
    });
  }

  @override
  void dispose() {
    pesoEditingController.dispose();
    alturaEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(
          kToolbarHeight,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(
              context,
            ).secondaryHeaderColor,
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(
                  0,
                  0,
                  0,
                  0.4,
                ),
                blurRadius:
                    4, // intensidade do blur
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: AppBar(
            iconTheme: const IconThemeData(
              color: Colors.deepPurple,
              // size: 26,
            ),
            backgroundColor: Colors
                .transparent, // transparente
            elevation: 0, // desliga sombra nativa
            title: Text(
              'Imc SetState',
              style: TextStyle(
                fontSize: 22,
                fontFamily: 'EduNSWACTCursive',
                fontWeight: FontWeight.w500,
                foreground: Paint()
                  ..shader =
                      const LinearGradient(
                        colors: [
                          Color.fromARGB(
                            213,
                            214,
                            200,
                            4,
                          ), // roxo
                          Color.fromARGB(
                            255,
                            255,
                            94,
                            0,
                          ), // rosa
                          Color.fromARGB(
                            204,
                            255,
                            217,
                            0,
                          ), // rosa
                          Color.fromARGB(
                            186,
                            192,
                            110,
                            55,
                          ), // rosa
                        ],
                        begin: Alignment.topLeft,
                        end:
                            Alignment.bottomRight,
                      ).createShader(
                        const Rect.fromLTWH(
                          0.0,
                          0.0,
                          200.0,
                          70.0,
                        ),
                      ),
                shadows: const [
                  Shadow(
                    offset: Offset(2, 2),
                    blurRadius: 4,
                    color: Color.fromARGB(
                      158,
                      0,
                      0,
                      0,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      backgroundColor: Colors.grey[400],
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: formkey,
            child: Column(
              children: [
                ImcGauge(imc: imc),
                const SizedBox(height: 10),
                TextFormField(
                  controller:
                      pesoEditingController,
                  decoration: InputDecoration(
                    labelText: 'Peso',
                    labelStyle: TextStyle(
                      color: const Color.fromARGB(
                        223,
                        0,
                        153,
                        255,
                      ),
                      shadows: [
                        Shadow(
                          offset: Offset(2, 2),
                          blurRadius: 4,
                          color: Color.fromARGB(
                            209,
                            7,
                            62,
                            241,
                          ),
                        ),
                      ],
                      fontFamily: 'Tourney',
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                    ),
                    filled: true,
                    fillColor:
                        const Color.fromARGB(
                          255,
                          90,
                          89,
                          81,
                        ).withValues(alpha: 0.5),
                    enabledBorder:
                        OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(
                                12,
                              ),
                          borderSide: BorderSide(
                            color: Colors.black
                                .withValues(
                                  alpha: 0.3,
                                ),
                          ),
                        ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(
                            12,
                          ),
                      borderSide: BorderSide(
                        color:
                            const Color.fromARGB(
                              255,
                              245,
                              230,
                              18,
                            ),
                        width: 2.5,
                      ),
                    ),
                  ),

                  keyboardType:
                      TextInputType.number,
                  style: TextStyle(
                    color: Color(0xFFFFFFFF),
                    fontFamily: 'Poppins',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  inputFormatters: [
                    CurrencyTextInputFormatter.currency(
                      locale: 'pt_BR',
                      symbol: '',
                      decimalDigits: 2,
                      turnOffGrouping: false,
                    ),
                  ],
                  validator: (String? value) {
                    if (value == null ||
                        value.isEmpty) {
                      return 'Peso Obrigatório';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller:
                      alturaEditingController,
                  decoration: InputDecoration(
                    labelText: 'Altura',
                    labelStyle: TextStyle(
                      color: const Color.fromARGB(
                        223,
                        0,
                        153,
                        255,
                      ),
                      shadows: [
                        Shadow(
                          offset: Offset(2, 2),
                          blurRadius: 4,
                          color: Color.fromARGB(
                            209,
                            7,
                            62,
                            241,
                          ),
                        ),
                      ],
                      fontFamily: 'Tourney',
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                    ),
                    filled: true,
                    fillColor:
                        const Color.fromARGB(
                          255,
                          90,
                          89,
                          81,
                        ).withValues(alpha: 0.5),
                    enabledBorder:
                        OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(
                                12,
                              ),
                          borderSide: BorderSide(
                            color: Colors.black
                                .withValues(
                                  alpha: 0.3,
                                ),
                          ),
                        ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(
                            12,
                          ),
                      borderSide: BorderSide(
                        color:
                            const Color.fromARGB(
                              255,
                              245,
                              230,
                              18,
                            ),
                        width: 2.5,
                      ),
                    ),
                  ),
                  keyboardType:
                      TextInputType.number,
                  style: TextStyle(
                    color: Color(0xFFFFFFFF),
                    fontFamily: 'Poppins',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  inputFormatters: [
                    CurrencyTextInputFormatter.currency(
                      locale: 'pt_BR',
                      symbol: '',
                      decimalDigits: 2,
                      turnOffGrouping: false,
                    ),
                  ],
                  validator: (String? value) {
                    if (value == null ||
                        value.isEmpty) {
                      return 'Altura Obrigatória';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    var formValid =
                        formkey.currentState
                            ?.validate() ??
                        false;

                    if (formValid) {
                      var formatter =
                          NumberFormat.decimalPattern(
                            'pt_BR',
                          );
                      double peso = formatter
                          .parse(
                            pesoEditingController
                                .text,
                          )
                          .toDouble();
                      double altura = formatter
                          .parse(
                            alturaEditingController
                                .text,
                          )
                          .toDouble();

                      double imcCalculado =
                          peso / pow(altura, 2);

                      var outputFormatter =
                          NumberFormat.decimalPattern(
                              'pt_BR',
                            )
                            ..minimumFractionDigits =
                                2
                            ..maximumFractionDigits =
                                2;

                      String imcFormatado =
                          outputFormatter.format(
                            imcCalculado,
                          );

                      setState(() {
                        imc = imcCalculado;
                        imcTexto = imcFormatado;
                      });

                      _calcularIMC(
                        peso: peso,
                        altura: altura,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color.fromARGB(
                          187,
                          235,
                          182,
                          23,
                        ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                            12,
                          ),
                    ),
                    padding:
                        const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                    elevation: 4, // sombra
                  ),
                  child: const Text(
                    'Calcular IMC',
                    style: TextStyle(
                      fontFamily:
                          'EduNSWACTCursive',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors
                          .white, // cor do texto
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
