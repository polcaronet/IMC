import 'package:flutter/material.dart';
import 'package:imc/widgets/imc_gauge_range.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class ImcGauge extends StatelessWidget {
  final double imc;
  const ImcGauge({super.key, required this.imc});

  @override
  Widget build(BuildContext context) {
    return SfRadialGauge(
      axes: <RadialAxis>[
        RadialAxis(
          showLabels: false,
          showAxisLine: false,
          showTicks: false,
          minimum: 12.5,
          maximum: 47.9,
          ranges: [
            ImcGaugeRange(
              color: Colors.blue,
              start: 12.5,
              end: 18.5,
              label: 'MAGREZA',
              labelStyle: GaugeTextStyle(
                fontFamily: 'Poppins',
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            ImcGaugeRange(
              color: Colors.green,
              start: 18.5,
              end: 24.9,
              label: 'NORMAL',
              labelStyle: GaugeTextStyle(
                fontFamily: 'Poppins',
                fontSize: 13,
                color: Colors.blueGrey[800],
                fontWeight: FontWeight.w600,
              ),
            ),
            ImcGaugeRange(
              color: Colors.yellow[600]!,
              start: 24.5,
              end: 29.9,
              label: 'SOBREPESO',
              labelStyle: GaugeTextStyle(
                fontFamily: 'Poppins',
                fontSize: 13,
                color: Colors.amber[800],
                fontWeight: FontWeight.w600,
              ),
            ),
            ImcGaugeRange(
              color: Colors.red[500]!,
              start: 29.9,
              end: 39.9,
              label: 'OBESIDADE',
              labelStyle: GaugeTextStyle(
                fontFamily: 'Poppins',
                fontSize: 13,
                color: Colors.deepOrange[100],
                fontWeight: FontWeight.w600,
              ),
            ),
            ImcGaugeRange(
              color: Colors.red[900]!,
              start: 39.9,
              end: 47.9,
              label: 'OBESIDADE GRAVE',
              labelStyle: GaugeTextStyle(
                fontFamily: 'Poppins',
                fontSize: 13,
                color: Colors.red[200],
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          pointers: [
            NeedlePointer(
              value: imc,
              enableAnimation: true,
            ),
          ],
        ),
      ],
    );
  }
}
