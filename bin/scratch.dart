import 'package:math_expressions/math_expressions.dart';

void main() {
  Parser p = Parser();
  final list = ["arccos(0.5)", "arctan(0.5)"];
  for (var expr in list) {
    try {
      Expression exp = p.parse(expr);
      print("$expr parsed: $exp of type ${exp.runtimeType}");
    } catch (e) {
      print("$expr Hata: $e");
    }
  }
}
