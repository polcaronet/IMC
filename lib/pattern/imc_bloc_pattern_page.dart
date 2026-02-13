import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:imc/pattern/imc_bloc_pattern_controller.dart';
import 'package:imc/pattern/imc_state.dart';
import 'package:imc/widgets/imc_gauge.dart';
import 'package:intl/intl.dart';

class ImcBlocPatternPage extends StatefulWidget {
  const ImcBlocPatternPage({super.key});

  @override
  State<ImcBlocPatternPage> createState() =>
      _ImcSetstatePageState();
}

class _ImcSetstatePageState
    extends State<ImcBlocPatternPage> {
  final controller = ImcBlocPatternController();
  final pesoEditingController =
      TextEditingController();
  final alturaEditingController =
      TextEditingController();
  final formkey = GlobalKey<FormState>();

  @override
  void dispose() {
    controller.dispose();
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
              'Imc BlocPattern',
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
                StreamBuilder<ImcState>(
                  stream: controller.imcOut,
                  builder: (context, snapshot) {
                    var imc =
                        snapshot.data?.imc ?? 0.0;
                    return ImcGauge(imc: imc);
                  },
                ),

                StreamBuilder<ImcState>(
                  stream: controller.imcOut,
                  builder: (context, snapshot) {
                    final dataValue =
                        snapshot.data;
                    if (dataValue
                        is ImcStateLoading) {
                      return Padding(
                        padding:
                            const EdgeInsets.all(
                              8.0,
                            ),
                        child: Center(
                          child: CircularProgressIndicator(
                            strokeWidth:
                                4.0, // Tamanho da espessura
                            valueColor:
                                AlwaysStoppedAnimation<
                                  Color
                                >(
                                  Colors
                                      .white, // Cor do indicador
                                ),
                          ),
                        ),
                      );
                    }
                    if (dataValue
                        is ImcStateError) {
                      return Text(
                        dataValue.message,
                      );
                    }
                    return SizedBox.shrink();
                  },
                ),
                const SizedBox(height: 10),

                TextFormField(
                  controller:
                      pesoEditingController,
                  cursorColor: Color.fromARGB(
                    255,
                    250,
                    217,
                    69,
                  ),
                  style: TextStyle(
                    color: Color.fromARGB(
                      255,
                      255,
                      230,
                      4,
                    ),
                    fontSize: 18,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: null,
                  keyboardType:
                      TextInputType.number,
                  inputFormatters: [
                    CurrencyTextInputFormatter.currency(
                      locale: 'pt_BR',
                      symbol: '',
                      decimalDigits: 2,
                      turnOffGrouping: false,
                    ),
                  ],
                  decoration: InputDecoration(
                    filled: true,
                    fillColor:
                        Colors.blueGrey[300],
                    labelText: 'Peso',
                    labelStyle: TextStyle(
                      color: Color.fromARGB(
                        255,
                        2,
                        91,
                        150,
                      ),
                      fontFamily: 'Tourney',
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                    ),
                    isDense: true,
                    enabledBorder:
                        OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(
                                12,
                              ),
                          borderSide: BorderSide(
                            color: Colors
                                .transparent,
                          ),
                        ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(
                            12,
                          ),
                      borderSide: BorderSide(
                        color: Color.fromARGB(
                          255,
                          255,
                          196,
                          4,
                        ), // Borda destacada ao digitar
                        width: 2,
                      ),
                    ),
                    errorStyle: TextStyle(
                      color: Color.fromARGB(
                        255,
                        236,
                        5,
                        5,
                      ),
                      fontSize: 13,
                      fontFamily:
                          'EduNSWACTCursive',
                      fontWeight: FontWeight.w500,
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(
                            12,
                          ),
                      borderSide: BorderSide(
                        color: Color.fromARGB(
                          255,
                          236,
                          5,
                          5,
                        ),
                        width: 2,
                      ),
                    ),
                    focusedErrorBorder:
                        OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(
                                12,
                              ),
                          borderSide: BorderSide(
                            color: Color.fromARGB(
                              255,
                              161,
                              160,
                              160,
                            ),
                            width: 2,
                          ),
                        ),
                  ),
                  validator: (String? value) {
                    if (value == null ||
                        value.isEmpty) {
                      return 'Peso Obrigatório!';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 10),
                TextFormField(
                  controller:
                      alturaEditingController,
                  cursorColor: Color.fromARGB(
                    255,
                    250,
                    217,
                    69,
                  ),
                  style: TextStyle(
                    color: Color.fromARGB(
                      255,
                      255,
                      230,
                      4,
                    ),
                    fontSize: 18,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: null,
                  keyboardType:
                      TextInputType.number,
                  inputFormatters: [
                    CurrencyTextInputFormatter.currency(
                      locale: 'pt_BR',
                      symbol: '',
                      decimalDigits: 2,
                      turnOffGrouping: false,
                    ),
                  ],
                  decoration: InputDecoration(
                    filled: true,
                    fillColor:
                        Colors.blueGrey[300],
                    labelText: 'Altura',
                    labelStyle: TextStyle(
                      color: Color.fromARGB(
                        255,
                        2,
                        91,
                        150,
                      ),
                      fontFamily: 'Tourney',
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                    ),
                    isDense: true,
                    enabledBorder:
                        OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(
                                12,
                              ),
                          borderSide: BorderSide(
                            color: Colors
                                .transparent,
                          ),
                        ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(
                            12,
                          ),
                      borderSide: BorderSide(
                        color: const Color.fromARGB(
                          255,
                          255,
                          196,
                          4,
                        ), // Borda destacada ao digitar
                        width: 2,
                      ),
                    ),
                    errorStyle: TextStyle(
                      color: Color.fromARGB(
                        255,
                        236,
                        5,
                        5,
                      ),
                      fontSize: 12,
                      fontFamily:
                          'EduNSWACTCursive',
                      fontWeight: FontWeight.w500,
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(
                            13,
                          ),
                      borderSide: BorderSide(
                        color: Color.fromARGB(
                          255,
                          236,
                          5,
                          5,
                        ),
                        width: 2,
                      ),
                    ),
                    focusedErrorBorder:
                        OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(
                                12,
                              ),
                          borderSide: BorderSide(
                            color: Color.fromARGB(
                              255,
                              161,
                              160,
                              160,
                            ),
                            width: 2,
                          ),
                        ),
                  ),
                  validator: (String? value) {
                    if (value == null ||
                        value.isEmpty) {
                      return 'Altura Obrigatória!';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    // Remove o foco de qualquer campo ativo
                    FocusScope.of(
                      context,
                    ).unfocus();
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

                      controller.calcularIMC(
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
                    overlayColor:
                        Colors.transparent,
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
