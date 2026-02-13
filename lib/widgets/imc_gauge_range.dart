import 'dart:ui';

import 'package:syncfusion_flutter_gauges/gauges.dart';

class ImcGaugeRange extends GaugeRange {
  ImcGaugeRange({
    super.key,
    required Color super.color,
    required double start,
    required double end,
    required String super.label,
    super.labelStyle,
  }) : super(
         startValue: start,
         endValue: end,
         sizeUnit: GaugeSizeUnit.factor,
         startWidth: 0.65,
         endWidth: 0.65,
       );
}
