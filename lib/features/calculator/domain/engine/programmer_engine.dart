/// Programcı (Programmer) modu için bitsel ve aritmetik tamsayı işlemlerini gerçekleştiren motor sınıfı.
/// AND (&), OR (|), XOR (^), NOT (~), Sola Kaydırma (<<) ve Sağa Kaydırma (>>) operatörlerini destekler.
class ProgrammerEngine {
  ProgrammerEngine._();

  /// İfadeyi tokenlara ayırır.
  static List<String> _tokenize(String expr, int radix) {
    final List<String> tokens = [];
    String numberBuffer = '';

    int i = 0;
    while (i < expr.length) {
      final char = expr[i];

      // Tabanına göre geçerli rakam kontrolü
      bool isValidDigit = false;
      if (radix == 16) {
        isValidDigit = RegExp(r'[0-9a-fA-F]').hasMatch(char);
      } else if (radix == 10) {
        isValidDigit = RegExp(r'[0-9]').hasMatch(char);
      } else if (radix == 8) {
        isValidDigit = RegExp(r'[0-7]').hasMatch(char);
      } else if (radix == 2) {
        isValidDigit = RegExp(r'[0-1]').hasMatch(char);
      }

      if (isValidDigit) {
        numberBuffer += char;
        i++;
      } else {
        if (numberBuffer.isNotEmpty) {
          tokens.add(numberBuffer);
          numberBuffer = '';
        }

        // << ve >> operatörleri kontrolü
        if (char == '<' && i + 1 < expr.length && expr[i + 1] == '<') {
          tokens.add('<<');
          i += 2;
        } else if (char == '>' && i + 1 < expr.length && expr[i + 1] == '>') {
          tokens.add('>>');
          i += 2;
        } else if (char == ' ' || char == '\t') {
          // Boşlukları atla
          i++;
        } else {
          // Tek karakterli operatörler: +, -, *, /, &, |, ^, ~, (, )
          tokens.add(char);
          i++;
        }
      }
    }

    if (numberBuffer.isNotEmpty) {
      tokens.add(numberBuffer);
    }
    return tokens;
  }

  /// Tokenize sırasında sayı tabanını BigInt'e çeviren güvenli hesaplama metodu.
  static BigInt evaluateSafe(String expression, int radix) {
    final tokens = _tokenize(expression, radix);
    final List<dynamic> parsedTokens = [];

    for (var token in tokens) {
      if (RegExp(r'^[0-9a-fA-F]+$').hasMatch(token)) {
        parsedTokens.add(BigInt.parse(token, radix: radix));
      } else {
        parsedTokens.add(token);
      }
    }

    // Shunting-Yard Algoritması
    final List<dynamic> output = [];
    final List<String> operators = [];

    final Map<String, int> precedence = {
      '~': 5,
      '<<': 4, '>>': 4,
      '*': 3, '/': 3,
      '+': 2, '-': 2,
      '&': 1, '^': 1, '|': 1,
    };

    for (var token in parsedTokens) {
      if (token is BigInt) {
        output.add(token);
      } else if (token == '(') {
        operators.add(token);
      } else if (token == ')') {
        while (operators.isNotEmpty && operators.last != '(') {
          output.add(operators.removeLast());
        }
        if (operators.isEmpty) throw FormatException('Eksik parantez');
        operators.removeLast();
      } else if (precedence.containsKey(token)) {
        while (operators.isNotEmpty &&
            operators.last != '(' &&
            precedence[operators.last]! >= precedence[token]!) {
          output.add(operators.removeLast());
        }
        operators.add(token);
      }
    }

    while (operators.isNotEmpty) {
      output.add(operators.removeLast());
    }

    // Postfix İfadenin Hesaplanması (Evaluate Postfix)
    final List<BigInt> stack = [];

    for (var token in output) {
      if (token is BigInt) {
        stack.add(token);
      } else {
        if (token == '~') {
          if (stack.isEmpty) throw FormatException('NOT operatörü için eksik parametre.');
          final val = stack.removeLast();
          stack.add(~val);
        } else {
          if (stack.length < 2) throw FormatException('Operatör için yetersiz parametre.');
          final b = stack.removeLast();
          final a = stack.removeLast();

          switch (token) {
            case '+': stack.add(a + b); break;
            case '-': stack.add(a - b); break;
            case '*': stack.add(a * b); break;
            case '/': 
              if (b == BigInt.zero) throw FormatException('Sıfıra bölünemez.');
              stack.add(a ~/ b); 
              break;
            case '&': stack.add(a & b); break;
            case '|': stack.add(a | b); break;
            case '^': stack.add(a ^ b); break;
            case '<<': stack.add(a << b.toInt()); break;
            case '>>': stack.add(a >> b.toInt()); break;
          }
        }
      }
    }

    if (stack.isEmpty) return BigInt.zero;
    return stack.last;
  }
}
