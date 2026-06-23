/// Birim dönüştürme işlemlerini gerçekleştiren motor sınıfı.
/// 12 farklı kategorideki (Uzunluk, Hacim, Sıcaklık vb.) birimlerin birbirlerine dönüştürülmesini sağlar.
class UnitConverterEngine {
  UnitConverterEngine._();

  /// Desteklenen dönüştürme kategorileri.
  static const List<String> categories = [
    'Uzunluk', 'Alan', 'Hacim', 'Kütle', 'Sıcaklık', 
    'Hız', 'Enerji', 'Güç', 'Basınç', 'Veri', 'Açı', 'Zaman'
  ];

  /// Kategorilere ait birim listeleri.
  static const Map<String, List<String>> units = {
    'Uzunluk': ['m', 'km', 'hm', 'dam', 'dm', 'cm', 'mm', 'µm', 'nm', 'Å', 'mi', 'yd', 'ft', 'in'],
    'Alan': ['m²', 'km²', 'ha', 'daa', 'a', 'dm²', 'cm²', 'mm²', 'acre', 'yd²', 'ft²', 'in²'],
    'Hacim': ['m³', 'kL', 'hL', 'daL', 'L', 'dL', 'cL', 'mL', 'µL', 'dm³', 'cm³', 'gallon', 'quart', 'pint', 'cup', 'fl oz', 'tbsp', 'tsp'],
    'Kütle': ['ton', 'q', 'kg', 'hg', 'dag', 'g', 'dg', 'cg', 'mg', 'µg', 'lb', 'oz', 'ct'],
    'Sıcaklık': ['°C', '°F', 'K', '°R'],
    'Hız': ['c', 'km/s', 'm/s', 'km/h', 'mph', 'knot', 'ft/s', 'Mach'],
    'Enerji': ['kWh', 'GJ', 'MJ', 'kJ', 'J', 'mJ', 'cal', 'kcal', 'eV', 'BTU', 'thm', 'erg'],
    'Güç': ['GW', 'MW', 'kW', 'W', 'mW', 'hp', 'BTU/hr', 'kcal/s', 'cal/s'],
    'Basınç': ['MPa', 'bar', 'atm', 'kPa', 'hPa', 'mbar', 'psi', 'torr', 'mmHg', 'mmH2O', 'inHg', 'Pa'],
    'Veri': ['PB', 'TB', 'GB', 'MB', 'KB', 'Byte', 'nibble', 'bit'],
    'Açı': ['tur', 'rad', 'grad', '°', 'arcmin', 'arcsec'],
    'Zaman': ['yüzyıl', 'yıl', 'hafta', 'gün', 'saat', 'ay', 'min', 's', 'ms', 'µs', 'ns'],
  };

  // --- Her Kategorinin Temel Birime Göre Çarpan Katsayıları ---
  // (Temel birimler: Uzunluk->m, Alan->m², Hacim->L, Kütle->kg, Hız->m/s, Enerji->J, Güç->W, Basınç->Pa, Veri->bit, Açı->°, Zaman->s)
  
  static const Map<String, double> _lengthFactors = {
    'm': 1.0,
    'km': 1000.0,
    'hm': 100.0,
    'dam': 10.0,
    'dm': 0.1,
    'cm': 0.01,
    'mm': 0.001,
    'µm': 1e-6,
    'nm': 1e-9,
    'Å': 1e-10,
    'mi': 1609.344,
    'yd': 0.9144,
    'ft': 0.3048,
    'in': 0.0254,
  };

  static const Map<String, double> _areaFactors = {
    'm²': 1.0,
    'km²': 1000000.0,
    'ha': 10000.0,
    'daa': 1000.0,
    'a': 100.0,
    'dm²': 0.01,
    'cm²': 1e-4,
    'mm²': 1e-6,
    'acre': 4046.8564224,
    'yd²': 0.83612736,
    'ft²': 0.09290304,
    'in²': 0.00064516,
  };

  static const Map<String, double> _volumeFactors = {
    'm³': 1000.0,
    'kL': 1000.0,
    'hL': 100.0,
    'daL': 10.0,
    'L': 1.0,
    'dL': 0.1,
    'cL': 0.01,
    'mL': 0.001,
    'µL': 1e-6,
    'dm³': 1.0,
    'cm³': 0.001,
    'gallon': 3.785411784,
    'quart': 0.946352946,
    'pint': 0.473176473,
    'cup': 0.2365882365,
    'fl oz': 0.02957352956,
    'tbsp': 0.01478676478,
    'tsp': 0.00492892159,
  };

  static const Map<String, double> _massFactors = {
    'ton': 1000.0,
    'q': 100.0,
    'kg': 1.0,
    'hg': 0.1,
    'dag': 0.01,
    'g': 0.001,
    'dg': 0.0001,
    'cg': 0.00001,
    'mg': 0.000001,
    'µg': 1e-9,
    'lb': 0.45359237,
    'oz': 0.028349523,
    'ct': 0.0002,
  };

  static const Map<String, double> _speedFactors = {
    'c': 299792458.0,
    'km/s': 1000.0,
    'm/s': 1.0,
    'km/h': 0.277777778,
    'mph': 0.44704,
    'knot': 0.514444444,
    'ft/s': 0.3048,
    'Mach': 340.29,
  };

  static const Map<String, double> _energyFactors = {
    'kWh': 3600000.0,
    'GJ': 1000000000.0,
    'MJ': 1000000.0,
    'kJ': 1000.0,
    'J': 1.0,
    'mJ': 0.001,
    'cal': 4.184,
    'kcal': 4184.0,
    'eV': 1.602176634e-19,
    'BTU': 1055.05585,
    'thm': 105505585.2,
    'erg': 1e-7,
  };

  static const Map<String, double> _powerFactors = {
    'GW': 1000000000.0,
    'MW': 1000000.0,
    'kW': 1000.0,
    'W': 1.0,
    'mW': 0.001,
    'hp': 745.699872,
    'BTU/hr': 0.29307107,
    'kcal/s': 4184.0,
    'cal/s': 4.184,
  };

  static const Map<String, double> _pressureFactors = {
    'MPa': 1000000.0,
    'bar': 100000.0,
    'atm': 101325.0,
    'kPa': 1000.0,
    'hPa': 100.0,
    'mbar': 100.0,
    'psi': 6894.75729,
    'torr': 133.3223684,
    'mmHg': 133.322387415,
    'mmH2O': 9.80665,
    'inHg': 3386.389,
    'Pa': 1.0,
  };

  static const Map<String, double> _dataFactors = {
    'PB': 8.0 * 1024 * 1024 * 1024 * 1024 * 1024,
    'TB': 8.0 * 1024 * 1024 * 1024 * 1024,
    'GB': 8.0 * 1024 * 1024 * 1024,
    'MB': 8.0 * 1024 * 1024,
    'KB': 8.0 * 1024,
    'Byte': 8.0,
    'nibble': 4.0,
    'bit': 1.0,
  };

  static const Map<String, double> _angleFactors = {
    'tur': 360.0,
    'rad': 57.295779513,
    'grad': 0.9,
    '°': 1.0,
    'arcmin': 1.0 / 60.0,
    'arcsec': 1.0 / 3600.0,
  };

  static const Map<String, double> _timeFactors = {
    'yüzyıl': 3153600000.0,
    'yıl': 31536000.0,
    'hafta': 604800.0,
    'gün': 86400.0,
    'saat': 3600.0,
    'ay': 2629746.0,
    'min': 60.0,
    's': 1.0,
    'ms': 0.001,
    'µs': 1e-6,
    'ns': 1e-9,
  };

  /// Verilen kategorideki değeri [fromUnit] biriminden [toUnit] birimine dönüştürür.
  static double convert(double value, String category, String fromUnit, String toUnit) {
    if (fromUnit == toUnit) return value;

    // Sıcaklık doğrusal olmayan (offset içeren) formüller gerektirir
    if (category == 'Sıcaklık') {
      return _convertTemperature(value, fromUnit, toUnit);
    }

    // İlgili kategori katsayı haritasını seç
    Map<String, double>? factors;
    switch (category) {
      case 'Uzunluk': factors = _lengthFactors; break;
      case 'Alan': factors = _areaFactors; break;
      case 'Hacim': factors = _volumeFactors; break;
      case 'Kütle': factors = _massFactors; break;
      case 'Hız': factors = _speedFactors; break;
      case 'Enerji': factors = _energyFactors; break;
      case 'Güç': factors = _powerFactors; break;
      case 'Basınç': factors = _pressureFactors; break;
      case 'Veri': factors = _dataFactors; break;
      case 'Açı': factors = _angleFactors; break;
      case 'Zaman': factors = _timeFactors; break;
    }

    if (factors == null || !factors.containsKey(fromUnit) || !factors.containsKey(toUnit)) {
      throw ArgumentError('Geçersiz birim dönüştürme talebi.');
    }

    // Temel birime dönüştür, ardından hedef birime dönüştür
    final double valueInBase = value * factors[fromUnit]!;
    return valueInBase / factors[toUnit]!;
  }

  /// Sıcaklık birimleri arası dönüştürme fonksiyonu.
  static double _convertTemperature(double value, String fromUnit, String toUnit) {
    // 1. Adım: Herhangi bir birimden Celsius'a çevir
    double celsius = 0.0;
    switch (fromUnit) {
      case '°C': celsius = value; break;
      case '°F': celsius = (value - 32.0) * 5.0 / 9.0; break;
      case 'K': celsius = value - 273.15; break;
      case '°R': celsius = (value - 491.67) * 5.0 / 9.0; break;
    }

    // 2. Adım: Celsius'tan hedef birime çevir
    switch (toUnit) {
      case '°C': return celsius;
      case '°F': return celsius * 9.0 / 5.0 + 32.0;
      case 'K': return celsius + 273.15;
      case '°R': return (celsius + 273.15) * 9.0 / 5.0;
    }
    return value;
  }
}
