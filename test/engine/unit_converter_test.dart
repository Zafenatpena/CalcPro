import 'package:flutter_test/flutter_test.dart';
import 'package:calcpro/features/unit_converter/domain/unit_converter_engine.dart';

void main() {
  group('Birim Dönüştürücü Katsayı ve Hesaplama Testleri', () {
    test('Uzunluk birimleri ara dönüşümleri', () {
      // 100 m = 1 hm
      expect(UnitConverterEngine.convert(100, 'Uzunluk', 'm', 'hm'), 1.0);

      // 10 m = 1 dam
      expect(UnitConverterEngine.convert(10, 'Uzunluk', 'm', 'dam'), 1.0);

      // 1 m = 10 dm
      expect(UnitConverterEngine.convert(1, 'Uzunluk', 'm', 'dm'), 10.0);

      // 1 km = 1000 m
      expect(UnitConverterEngine.convert(1, 'Uzunluk', 'km', 'm'), 1000.0);
    });

    test('Alan birimleri ara dönüşümleri', () {
      // 1000 m² = 1 daa (dönüm)
      expect(UnitConverterEngine.convert(1000, 'Alan', 'm²', 'daa'), 1.0);

      // 100 m² = 1 a (ar)
      expect(UnitConverterEngine.convert(100, 'Alan', 'm²', 'a'), 1.0);

      // 1 ha = 10000 m²
      expect(UnitConverterEngine.convert(1, 'Alan', 'ha', 'm²'), 10000.0);
    });

    test('Hacim birimleri ara dönüşümleri', () {
      // 1000 L = 1 kL
      expect(UnitConverterEngine.convert(1000, 'Hacim', 'L', 'kL'), 1.0);

      // 1 L = 10 dL
      expect(UnitConverterEngine.convert(1, 'Hacim', 'L', 'dL'), 10.0);

      // 1 L = 100 cL
      expect(UnitConverterEngine.convert(1, 'Hacim', 'L', 'cL'), 100.0);
    });

    test('Kütle birimleri ara dönüşümleri', () {
      // 100 kg = 1 q (kental)
      expect(UnitConverterEngine.convert(100, 'Kütle', 'kg', 'q'), 1.0);

      // 1 kg = 10 hg
      expect(UnitConverterEngine.convert(1, 'Kütle', 'kg', 'hg'), 10.0);

      // 1 kg = 100 dag
      expect(UnitConverterEngine.convert(1, 'Kütle', 'kg', 'dag'), 100.0);
    });

    test('Açı birimleri ara dönüşümleri', () {
      // 1 tur = 360°
      expect(UnitConverterEngine.convert(1, 'Açı', 'tur', '°'), 360.0);

      // 1° = 60 arcmin
      expect(UnitConverterEngine.convert(1, 'Açı', '°', 'arcmin'), 60.0);
    });

    test('Zaman birimleri ara dönüşümleri', () {
      // 1 yüzyıl = 100 yıl
      expect(UnitConverterEngine.convert(1, 'Zaman', 'yüzyıl', 'yıl'), 100.0);

      // 1 yıl ~ 12 ay (katsayısal olarak 31536000 / 2629746 = 11.992)
      expect(UnitConverterEngine.convert(1, 'Zaman', 'yıl', 'ay'), closeTo(12.0, 0.01));
    });
  });
}
