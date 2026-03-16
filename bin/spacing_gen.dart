import 'package:spacing_gen/spacing_gen.dart';

void main(List<String> args) {
  double base = 4.0;
  String outputDir = 'lib';

  for (var arg in args) {
    if (arg.startsWith("base=")) {
      final value = arg.split("=")[1];
      base = double.tryParse(value) ?? base;
    } else if (arg.startsWith("output=")) {
      outputDir = arg.split("=")[1];
    }
  }

  generateSpacing(base, outputDir);
}
