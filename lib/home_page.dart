import 'package:flutter/material.dart';
import 'package:imc/change/imc_change_notifier_page.dart';
import 'package:imc/notifier/value_notifier_page.dart';
import 'package:imc/pattern/imc_bloc_pattern_page.dart';
import 'package:imc/setState/imc_setstate_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _goToPage(
    BuildContext context,
    Widget page,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => page,
      ),
    );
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
                offset: Offset(
                  0,
                  2,
                ), // deslocamento da sombra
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
              'Home Page',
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
      body: Center(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                _goToPage(
                  context,
                  const ImcSetstatePage(),
                );
              },
              style: ButtonStyle(
                backgroundColor:
                    WidgetStateProperty.resolveWith<
                      Color?
                    >((Set<WidgetState> states) {
                      return const Color.fromARGB(
                        255,
                        243,
                        117,
                        33,
                      ); // Default color
                    }),
                shape:
                    WidgetStateProperty.all<
                      RoundedRectangleBorder
                    >(
                      RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                              12,
                            ),
                      ),
                    ),
                padding:
                    WidgetStateProperty.all<
                      EdgeInsetsGeometry
                    >(
                      const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                elevation:
                    WidgetStateProperty.all<
                      double
                    >(4), // sombra
                shadowColor:
                    WidgetStateProperty.all<
                      Color
                    >(
                      const Color.fromARGB(
                        158,
                        0,
                        0,
                        0,
                      ),
                    ),
              ),
              child: const Text(
                'SetState',
                style: TextStyle(
                  fontFamily: 'Tourney',
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: Colors
                      .white, // cor do texto
                ),
              ),
            ),
            const SizedBox(height: 5),
            ElevatedButton(
              onPressed: () {
                _goToPage(
                  context,
                  ValueNotifierPage(),
                );
              },
              style: ButtonStyle(
                backgroundColor:
                    WidgetStateProperty.resolveWith<
                      Color?
                    >((Set<WidgetState> states) {
                      return const Color.fromARGB(
                        255,
                        243,
                        117,
                        33,
                      ); // Default color
                    }),
                shape:
                    WidgetStateProperty.all<
                      RoundedRectangleBorder
                    >(
                      RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                              12,
                            ),
                      ),
                    ),
                padding:
                    WidgetStateProperty.all<
                      EdgeInsetsGeometry
                    >(
                      const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                elevation:
                    WidgetStateProperty.all<
                      double
                    >(4), // sombra
                shadowColor:
                    WidgetStateProperty.all<
                      Color
                    >(
                      const Color.fromARGB(
                        158,
                        0,
                        0,
                        0,
                      ),
                    ),
              ),
              child: const Text(
                'ValueNotifier',
                style: TextStyle(
                  fontFamily: 'Tourney',
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: Colors
                      .white, // cor do texto
                ),
              ),
            ),
            const SizedBox(height: 5),
            ElevatedButton(
              onPressed: () {
                _goToPage(
                  context,
                  ImcChangeNotifierPage(),
                );
              },
              style: ButtonStyle(
                backgroundColor:
                    WidgetStateProperty.resolveWith<
                      Color?
                    >((Set<WidgetState> states) {
                      return const Color.fromARGB(
                        255,
                        243,
                        117,
                        33,
                      ); // Default color
                    }),
                shape:
                    WidgetStateProperty.all<
                      RoundedRectangleBorder
                    >(
                      RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                              12,
                            ),
                      ),
                    ),
                padding:
                    WidgetStateProperty.all<
                      EdgeInsetsGeometry
                    >(
                      const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                elevation:
                    WidgetStateProperty.all<
                      double
                    >(4), // sombra
                shadowColor:
                    WidgetStateProperty.all<
                      Color
                    >(
                      const Color.fromARGB(
                        158,
                        0,
                        0,
                        0,
                      ),
                    ),
              ),
              child: const Text(
                'ChangeNotifier',
                style: TextStyle(
                  fontFamily: 'Tourney',
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: Colors
                      .white, // cor do texto
                ),
              ),
            ),
            const SizedBox(height: 5),
            ElevatedButton(
              onPressed: () {
                _goToPage(
                  context,
                  const ImcBlocPatternPage(),
                );
              },
              style: ButtonStyle(
                backgroundColor:
                    WidgetStateProperty.resolveWith<
                      Color?
                    >((Set<WidgetState> states) {
                      return const Color.fromARGB(
                        255,
                        243,
                        117,
                        33,
                      ); // Default color
                    }),
                shape:
                    WidgetStateProperty.all<
                      RoundedRectangleBorder
                    >(
                      RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                              12,
                            ),
                      ),
                    ),
                padding:
                    WidgetStateProperty.all<
                      EdgeInsetsGeometry
                    >(
                      const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                elevation:
                    WidgetStateProperty.all<
                      double
                    >(4), // sombra
                shadowColor:
                    WidgetStateProperty.all<
                      Color
                    >(
                      const Color.fromARGB(
                        158,
                        0,
                        0,
                        0,
                      ),
                    ),
              ),
              child: const Text(
                'Bloc Pattern Streams',
                style: TextStyle(
                  fontFamily: 'Tourney',
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: Colors
                      .white, // cor do texto
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
