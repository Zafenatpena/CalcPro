import 'dart:math' as math;
import 'package:math_expressions/math_expressions.dart';

/// Açı birimleri
enum AngleMode { degree, radian, gradian }

/// Hesaplama hatalarını temsil eden hata kodları.
enum CalcError {
  divisionByZero,  // Sıfıra bölme hatası
  domain,          // Tanım kümesi hatası (örn. negatif karekök, geçersiz log tabanı)
  overflow,        // Taşma hatası (örn. çok büyük sayısal sonuçlar)
  parse,           // Sözdizimi veya ifade ayrıştırma hatası
  factorialRange,  // Faktöriyel aralığı hatası (yalnızca 0-170 arası tamsayılar)
  unknown          // Bilinmeyen hata
}

/// Either Pattern gerçekleştirimi için kullanılan soyut Result sınıfı.
abstract class Result<S, E> {
  const Result();
  
  /// Sonuca göre başarı veya hata fonksiyonunu çalıştırır.
  T fold<T>(T Function(S success) onSuccess, T Function(E error) onError);
  
  bool get isSuccess => this is Success<S, E>;
  bool get isError => this is Failure<S, E>;
}

/// Başarılı sonucu temsil eden sınıf.
class Success<S, E> extends Result<S, E> {
  final S value;
  const Success(this.value);
  
  @override
  T fold<T>(T Function(S success) onSuccess, T Function(E error) onError) {
    return onSuccess(value);
  }
}

/// Hatalı sonucu temsil eden sınıf.
class Failure<S, E> extends Result<S, E> {
  final E error;
  const Failure(this.error);
  
  @override
  T fold<T>(T Function(S success) onSuccess, T Function(E error) onError) {
    return onError(error);
  }
}

/// Bilimsel hesaplama motorunun soyut arayüzü.
abstract class ScientificEngine {
  /// Matematiksel ifadeyi ayrıştırır ve hesaplar.
  Result<double, CalcError> evaluate(String expression, {AngleMode mode = AngleMode.degree});

  // Trigonometrik Fonksiyonlar
  double sin(double x, AngleMode mode);
  double cos(double x, AngleMode mode);
  double tan(double x, AngleMode mode);
  double asin(double x, AngleMode mode);
  double acos(double x, AngleMode mode);
  double atan(double x, AngleMode mode);
  double sinh(double x);
  double cosh(double x);
  double tanh(double x);

  // Logaritmik ve Üstel Fonksiyonlar
  double log10(double x);
  double log2(double x);
  double logN(double x, double base);
  double ln(double x);

  // Kombinatorik Fonksiyonlar
  double factorial(int n);
  double nCr(int n, int r);
  double nPr(int n, int r);
}

/// Bilimsel hesaplama motorunun somut gerçekleştirimi.
class ScientificEngineImpl implements ScientificEngine {
  
  @override
  Result<double, CalcError> evaluate(String expression, {AngleMode mode = AngleMode.degree}) {
    try {
      // Çarpma ve bölme işaretlerini standart sembollere çevir
      String processed = expression.replaceAll('×', '*').replaceAll('÷', '/');
      
      // Ters trigonometrik kısaltmaları (asin, acos, atan) parser'ın anladığı biçime (arcsin, arccos, arctan) dönüştür
      processed = processed.replaceAll('asin(', 'arcsin(')
                           .replaceAll('acos(', 'arccos(')
                           .replaceAll('atan(', 'arctan(');
      
      // Faktöriyel işaretlerini fact(x) biçimine çevir
      processed = _preprocessFactorial(processed);
      
      // Özel fonksiyonları (nCr, nPr, sinh vb.) çöz
      processed = _preprocessCustomFunctions(processed);
      
      // Fiziksel/Matematiksel sabitleri sayısal değerleriyle değiştir
      processed = _replaceConstants(processed);
      
      if (processed.trim().isEmpty) {
        return const Failure(CalcError.parse);
      }

      final Parser p = Parser();
      final Expression exp = p.parse(processed);
      final ContextModel cm = ContextModel();

      final double val = _evalExpression(exp, cm, mode);
      
      if (val.isNaN) {
        return const Failure(CalcError.domain);
      }
      if (val.isInfinite) {
        return const Failure(CalcError.overflow);
      }
      
      return Success(val);
    } on CalcException catch (e) {
      return Failure(e.error);
    } on FormatException {
      return const Failure(CalcError.parse);
    } catch (e) {
      return const Failure(CalcError.unknown);
    }
  }

  // --- Yardımcı Metotlar ---

  /// Faktöriyel sembolünü (x!) fonksiyon çağrısına (fact(x)) dönüştürür.
  String _preprocessFactorial(String expr) {
    String temp = expr;
    int index;
    while ((index = temp.indexOf('!')) != -1) {
      int start = index - 1;
      if (start < 0) throw CalcException(CalcError.parse);

      if (temp[start] == ')') {
        int openCount = 1;
        int i = start - 1;
        while (i >= 0 && openCount > 0) {
          if (temp[i] == ')') openCount++;
          if (temp[i] == '(') openCount--;
          i--;
        }
        if (openCount > 0) throw CalcException(CalcError.parse);
        String inner = temp.substring(i + 2, start);
        temp = temp.replaceRange(i + 1, index + 1, 'fact($inner)');
      } else {
        int i = start;
        while (i >= 0 && (RegExp(r'[a-zA-Z0-9\.]').hasMatch(temp[i]))) {
          i--;
        }
        String inner = temp.substring(i + 1, start + 1);
        temp = temp.replaceRange(i + 1, index + 1, 'fact($inner)');
      }
    }
    return temp;
  }

  /// Özel fonksiyonları arayıp recursive olarak kendi parametreleriyle değerlendirir.
  String _preprocessCustomFunctions(String expr) {
    String temp = expr;
    final List<String> functions = ['nCr', 'nPr', 'sinh', 'cosh', 'tanh', 'fact'];
    
    bool foundAny = true;
    while (foundAny) {
      foundAny = false;
      for (var func in functions) {
        int idx = temp.indexOf('$func(');
        if (idx != -1) {
          int argStart = idx + func.length + 1;
          int openCount = 1;
          int i = argStart;
          int commaIdx = -1;
          
          while (i < temp.length && openCount > 0) {
            if (temp[i] == '(') openCount++;
            if (temp[i] == ')') openCount--;
            if (temp[i] == ',' && openCount == 1) {
              commaIdx = i;
            }
            if (openCount > 0) i++;
          }
          
          if (openCount > 0) throw CalcException(CalcError.parse);
          
          if (func == 'nCr' || func == 'nPr') {
            if (commaIdx == -1) throw CalcException(CalcError.parse);
            String arg1 = temp.substring(argStart, commaIdx);
            String arg2 = temp.substring(commaIdx + 1, i);
            
            // Parametreleri kendi içinde hesapla
            final res1 = evaluate(arg1);
            final res2 = evaluate(arg2);
            
            if (res1.isError || res2.isError) {
              throw CalcException(res1.isError ? (res1 as Failure).error : (res2 as Failure).error);
            }
            
            double val1 = (res1 as Success<double, CalcError>).value;
            double val2 = (res2 as Success<double, CalcError>).value;
            double result = (func == 'nCr') ? nCr(val1.round(), val2.round()) : nPr(val1.round(), val2.round());
            
            temp = temp.replaceRange(idx, i + 1, result.toString());
            foundAny = true;
            break;
          } else {
            String arg = temp.substring(argStart, i);
            final res = evaluate(arg);
            if (res.isError) {
              throw CalcException((res as Failure).error);
            }
            double val = (res as Success<double, CalcError>).value;
            double result;
            
            if (func == 'fact') {
              result = factorial(val.round());
            } else if (func == 'sinh') {
              result = sinh(val);
            } else if (func == 'cosh') {
              result = cosh(val);
            } else { // tanh
              result = tanh(val);
            }
            
            temp = temp.replaceRange(idx, i + 1, result.toString());
            foundAny = true;
            break;
          }
        }
      }
    }
    return temp;
  }

  /// Sabitlerin (pi, e vb.) yerlerine karşılık gelen değerlerini koyar.
  String _replaceConstants(String expr) {
    String temp = expr;
    temp = temp.replaceAll(RegExp(r'\bpi\b'), math.pi.toString());
    temp = temp.replaceAll(RegExp(r'\be\b'), math.e.toString());
    temp = temp.replaceAll(RegExp(r'\bphi\b'), '1.618033988749895');
    temp = temp.replaceAll(RegExp(r'\bc\b'), '299792458');
    temp = temp.replaceAll(RegExp(r'\bg\b'), '9.80665');
    return temp;
  }

  /// math_expressions AST yapısını recursive olarak dolaşarak değerlendirir.
  double _evalExpression(Expression exp, ContextModel cm, AngleMode angleMode) {
    if (exp is Number) {
      return exp.value;
    } else if (exp is Variable) {
      if (exp.name == 'anon') {
        // Fonksiyonlar içerisindeki bound değişkenlerin değerini çek
        return _evalExpression((exp as dynamic).value, cm, angleMode);
      }
      return cm.getExpression(exp.name).evaluate(EvaluationType.REAL, cm);
    } else if (exp is UnaryMinus) {
      return -_evalExpression(exp.exp, cm, angleMode);
    } else if (exp is Plus) {
      return _evalExpression(exp.first, cm, angleMode) + _evalExpression(exp.second, cm, angleMode);
    } else if (exp is Minus) {
      return _evalExpression(exp.first, cm, angleMode) - _evalExpression(exp.second, cm, angleMode);
    } else if (exp is Times) {
      return _evalExpression(exp.first, cm, angleMode) * _evalExpression(exp.second, cm, angleMode);
    } else if (exp is Divide) {
      double denom = _evalExpression(exp.second, cm, angleMode);
      if (denom == 0) throw CalcException(CalcError.divisionByZero);
      return _evalExpression(exp.first, cm, angleMode) / denom;
    } else if (exp is Power) {
      return math.pow(_evalExpression(exp.first, cm, angleMode), _evalExpression(exp.second, cm, angleMode)).toDouble();
    } else if (exp is Modulo) {
      return _evalExpression(exp.first, cm, angleMode) % _evalExpression(exp.second, cm, angleMode);
    } else if (exp is Sin) {
      double val = _evalExpression(exp.arg, cm, angleMode);
      return sin(val, angleMode);
    } else if (exp is Cos) {
      double val = _evalExpression(exp.arg, cm, angleMode);
      return cos(val, angleMode);
    } else if (exp is Tan) {
      double val = _evalExpression(exp.arg, cm, angleMode);
      return tan(val, angleMode);
    } else if (exp is Asin) {
      double val = _evalExpression(exp.arg, cm, angleMode);
      return asin(val, angleMode);
    } else if (exp is Acos) {
      double val = _evalExpression(exp.arg, cm, angleMode);
      return acos(val, angleMode);
    } else if (exp is Atan) {
      double val = _evalExpression(exp.arg, cm, angleMode);
      return atan(val, angleMode);
    } else if (exp is Ln) {
      double val = _evalExpression(exp.arg, cm, angleMode);
      return ln(val);
    } else if (exp is Log) {
      double base = _evalExpression(exp.base, cm, angleMode);
      double val = _evalExpression(exp.arg, cm, angleMode);
      return logN(val, base);
    } else if (exp is Sqrt) {
      double val = _evalExpression(exp.arg, cm, angleMode);
      if (val < 0) throw CalcException(CalcError.domain);
      return math.sqrt(val);
    } else if (exp is Abs) {
      return _evalExpression(exp.arg, cm, angleMode).abs();
    } else if (exp is Ceil) {
      return _evalExpression(exp.arg, cm, angleMode).ceilToDouble();
    } else if (exp is Floor) {
      return _evalExpression(exp.arg, cm, angleMode).floorToDouble();
    }
    return exp.evaluate(EvaluationType.REAL, cm);
  }

  // --- Açı Birim Dönüşüm Yardımcıları ---
  
  double _toRadians(double value, AngleMode mode) {
    switch (mode) {
      case AngleMode.degree:
        return value * math.pi / 180.0;
      case AngleMode.gradian:
        return value * math.pi / 200.0;
      case AngleMode.radian:
        return value;
    }
  }

  double _fromRadians(double value, AngleMode mode) {
    switch (mode) {
      case AngleMode.degree:
        return value * 180.0 / math.pi;
      case AngleMode.gradian:
        return value * 200.0 / math.pi;
      case AngleMode.radian:
        return value;
    }
  }

  // --- Arayüz Gerçekleştirmeleri ---

  @override
  double sin(double x, AngleMode mode) => math.sin(_toRadians(x, mode));

  @override
  double cos(double x, AngleMode mode) => math.cos(_toRadians(x, mode));

  @override
  double tan(double x, AngleMode mode) {
    double rad = _toRadians(x, mode);
    // Tan 90 derece durumunda tanımsızlık kontrolü
    if ((rad / (math.pi / 2) - 1).abs() % 2 < 1e-9) {
      throw CalcException(CalcError.domain);
    }
    return math.tan(rad);
  }

  @override
  double asin(double x, AngleMode mode) {
    if (x < -1 || x > 1) throw CalcException(CalcError.domain);
    return _fromRadians(math.asin(x), mode);
  }

  @override
  double acos(double x, AngleMode mode) {
    if (x < -1 || x > 1) throw CalcException(CalcError.domain);
    return _fromRadians(math.acos(x), mode);
  }

  @override
  double atan(double x, AngleMode mode) => _fromRadians(math.atan(x), mode);

  @override
  double sinh(double x) => (math.exp(x) - math.exp(-x)) / 2;

  @override
  double cosh(double x) => (math.exp(x) + math.exp(-x)) / 2;

  @override
  double tanh(double x) {
    double ex = math.exp(x);
    double emx = math.exp(-x);
    return (ex - emx) / (ex + emx);
  }

  @override
  double log10(double x) {
    if (x <= 0) throw CalcException(CalcError.domain);
    return math.log(x) / math.ln10;
  }

  @override
  double log2(double x) {
    if (x <= 0) throw CalcException(CalcError.domain);
    return math.log(x) / math.ln2;
  }

  @override
  double logN(double x, double base) {
    if (base <= 0 || base == 1 || x <= 0) throw CalcException(CalcError.domain);
    return math.log(x) / math.log(base);
  }

  @override
  double ln(double x) {
    if (x <= 0) throw CalcException(CalcError.domain);
    return math.log(x);
  }

  @override
  double factorial(int n) {
    if (n < 0 || n > 170) throw CalcException(CalcError.factorialRange);
    double result = 1.0;
    for (int i = 2; i <= n; i++) {
      result *= i;
    }
    return result;
  }

  @override
  double nCr(int n, int r) {
    if (n < 0 || r < 0 || r > n) throw CalcException(CalcError.domain);
    try {
      return factorial(n) / (factorial(r) * factorial(n - r));
    } catch (e) {
      throw CalcException(CalcError.overflow);
    }
  }

  @override
  double nPr(int n, int r) {
    if (n < 0 || r < 0 || r > n) throw CalcException(CalcError.domain);
    try {
      return factorial(n) / factorial(n - r);
    } catch (e) {
      throw CalcException(CalcError.overflow);
    }
  }
}

/// Özel hesap motoru istisnası.
class CalcException implements Exception {
  final CalcError error;
  CalcException(this.error);
}
