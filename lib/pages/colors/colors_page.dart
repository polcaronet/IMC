import 'package:flutter/material.dart';

class ColorsPage extends StatelessWidget {
  const ColorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // final colors = Colors.indigo;
    // final colors = Colors.indigo.withValues(
    //   alpha: 0.5,
    // );
    // final colors = Color.fromRGBO(0, 0, 255, 1);
    final colors = const Color(0xFF45D1FD);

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
              color: Colors.deepOrangeAccent,
              // size: 26,
            ),
            backgroundColor: Colors
                .transparent, // transparente
            elevation: 0, // desliga sombra nativa
            title: Text(
              'Colors Page',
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
      backgroundColor: Colors.grey[300],
      body: Center(
        child: Container(
          width: 400,
          height: 400,
          color: colors,
        ),
      ),
    );
  }
}
