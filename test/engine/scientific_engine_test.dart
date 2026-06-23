import 'package:flutter_test/flutter_test.dart';
import 'package:calcpro/features/calculator/domain/engine/scientific_engine.dart';

void main() {
  late ScientificEngine engine;

  setUp(() {
    engine = ScientificEngineImpl();
  });

  group('Standart Hesaplamalar ve Öncelik Testleri', () {
    test('Dört işlem testi', () {
      final res = engine.evaluate('2 + 3 * 4 - 6 / 2');
      expect(res.isSuccess, true);
      expect((res as Success).value, 11.0);
    });

    test('Sıfıra bölme hatası testi', () {
      final res = engine.evaluate('5 / 0');
      expect(res.isError, true);
      expect((res as Failure).error, CalcError.divisionByZero);
    });

    test('Ondalık ve negatif sayılar testi', () {
      final res = engine.evaluate('-2.5 * 4');
      expect(res.isSuccess, true);
      expect((res as Success).value, -10.0);
    });

    test('Modulo işlemi testi', () {
      final res = engine.evaluate('10 % 3');
      expect(res.isSuccess, true);
      expect((res as Success).value, 1.0);
    });
  });

  group('Trigonometrik Fonksiyonlar ve Açı Modu Testleri', () {
    test('Derece modunda sin(30) testi', () {
      final res = engine.evaluate('sin(30)', mode: AngleMode.degree);
      expect((res as Success).value, closeTo(0.5, 1e-9));
    });

    test('Radyan modunda sin(pi/6) testi', () {
      final res = engine.evaluate('sin(pi / 6)', mode: AngleMode.radian);
      expect((res as Success).value, closeTo(0.5, 1e-9));
    });

    test('Derece modunda cos(60) testi', () {
      final res = engine.evaluate('cos(60)', mode: AngleMode.degree);
      expect((res as Success).value, closeTo(0.5, 1e-9));
    });

    test('Tanım kümesi dışı arcsin hatası', () {
      final res = engine.evaluate('asin(1.5)', mode: AngleMode.degree);
      expect(res.isError, true);
      expect((res as Failure).error, CalcError.domain);
    });
  });

  group('Logaritmik ve Üstel Fonksiyon Testleri', () {
    test('Doğal logaritma (ln) testi', () {
      final res = engine.evaluate('ln(e)');
      expect((res as Success).value, closeTo(1.0, 1e-9));
    });

    test('Logaritma taban testi log(2, 8)', () {
      final res = engine.evaluate('log(2, 8)');
      expect((res as Success).value, closeTo(3.0, 1e-9));
    });

    test('Üstel işlem testi', () {
      final res = engine.evaluate('2^3');
      expect((res as Success).value, 8.0);
    });

    test('Geçersiz logaritma argümanı testi (ln(-5))', () {
      final res = engine.evaluate('ln(-5)');
      expect(res.isError, true);
      expect((res as Failure).error, CalcError.domain);
    });
  });

  group('Kombinatorik ve Faktöriyel Testleri', () {
    test('Temel faktöriyel (!) testi', () {
      final res = engine.evaluate('5!');
      expect((res as Success).value, 120.0);
    });

    test('Karmaşık faktöriyel ifadesi testi ((3+2)!)', () {
      final res = engine.evaluate('(3 + 2)!');
      expect((res as Success).value, 120.0);
    });

    test('Kombinasyon (nCr) testi', () {
      final res = engine.evaluate('nCr(5, 2)');
      expect((res as Success).value, 10.0);
    });

    test('Permütasyon (nPr) testi', () {
      final res = engine.evaluate('nPr(5, 2)');
      expect((res as Success).value, 20.0);
    });

    test('Sınır dışı faktöriyel aralığı hatası testi', () {
      final res = engine.evaluate('171!');
      expect(res.isError, true);
      expect((res as Failure).error, CalcError.factorialRange);
    });
  });

  group('Sabitler ve Karmaşık İfadeler Testleri', () {
    test('Pi, e ve Altın Oran (phi) çarpımı', () {
      final res = engine.evaluate('pi * e * phi');
      expect(res.isSuccess, true);
      expect((res as Success).value, closeTo(3.141592653589793 * 2.718281828459045 * 1.618033988749895, 1e-9));
    });

    test('Karekök (sqrt) ve Mutlak değer (abs) testi', () {
      final res = engine.evaluate('sqrt(16) + abs(-10) + ceil(3.2)');
      expect((res as Success).value, 18.0);
    });
  });
}
