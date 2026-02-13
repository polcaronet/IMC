import 'dart:async';
import 'dart:math';

import 'package:imc/pattern/imc_state.dart';

class ImcBlocPatternController {
  final _imcStreamController =
      StreamController<ImcState>.broadcast();

  Stream<ImcState> get imcOut =>
      _imcStreamController.stream;

  ImcBlocPatternController() {
    _imcStreamController.add(ImcStateLoading());
  }

  Future<void> calcularIMC({
    required double peso,
    required double altura,
  }) async {
    try {
      _imcStreamController.add(ImcStateLoading());

      await Future.delayed(Duration(seconds: 2));

      final imc = peso / pow(altura, 2);
      if (imc.isInfinite || imc.isNaN) {
        throw Exception('Altura inválida');
      }

      _imcStreamController.add(
        ImcState(imc: imc),
      );
    } on Exception catch (e) {
      _imcStreamController.add(
        ImcStateError(
          message: 'Erro ao calcular $e',
        ),
      );
    }
  }

  void dispose() {
    _imcStreamController.close();
  }
}
