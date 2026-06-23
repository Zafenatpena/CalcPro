import 'dart:math' as math;

/// İstatistik veri serilerini analiz eden motor sınıfı.
/// Ortalama, medyan, mod, standart sapma, varyans, min, max ve toplam değerlerini hesaplar.
class StatisticsEngine {
  StatisticsEngine._();

  /// Verilerin aritmetik ortalamasını hesaplar.
  static double mean(List<double> data) {
    if (data.isEmpty) return 0.0;
    return sum(data) / data.length;
  }

  /// Verilerin medyanını (ortanca değerini) bulur.
  static double median(List<double> data) {
    if (data.isEmpty) return 0.0;
    final sorted = List<double>.from(data)..sort();
    final n = sorted.length;
    if (n % 2 == 1) {
      return sorted[n ~/ 2];
    } else {
      return (sorted[(n ~/ 2) - 1] + sorted[n ~/ 2]) / 2.0;
    }
  }

  /// Verilerin modunu (en çok tekrar eden değerini) bulur.
  static List<double> mode(List<double> data) {
    if (data.isEmpty) return [];
    final Map<double, int> freq = {};
    for (var val in data) {
      freq[val] = (freq[val] ?? 0) + 1;
    }

    int maxCount = 0;
    freq.forEach((_, count) {
      if (count > maxCount) maxCount = count;
    });

    // Eğer tüm değerler eşit sayıda tekrar ediyorsa mod yoktur (örneğin hepsi 1 kez)
    if (maxCount == 1 && data.length > 1) return [];

    final List<double> modes = [];
    freq.forEach((val, count) {
      if (count == maxCount) {
        modes.add(val);
      }
    });
    return modes;
  }

  /// Verilerin örneklem standart sapmasını (s) hesaplar (Bessel düzeltmesiyle).
  static double sampleStdDev(List<double> data) {
    if (data.length <= 1) return 0.0;
    return math.sqrt(sampleVariance(data));
  }

  /// Verilerin popülasyon standart sapmasını (σ) hesaplar.
  static double populationStdDev(List<double> data) {
    if (data.isEmpty) return 0.0;
    return math.sqrt(populationVariance(data));
  }

  /// Verilerin örneklem varyansını (s²) hesaplar.
  static double sampleVariance(List<double> data) {
    if (data.length <= 1) return 0.0;
    final avg = mean(data);
    double sumSqDiff = 0.0;
    for (var val in data) {
      sumSqDiff += math.pow(val - avg, 2);
    }
    return sumSqDiff / (data.length - 1);
  }

  /// Verilerin popülasyon varyansını (σ²) hesaplar.
  static double populationVariance(List<double> data) {
    if (data.isEmpty) return 0.0;
    final avg = mean(data);
    double sumSqDiff = 0.0;
    for (var val in data) {
      sumSqDiff += math.pow(val - avg, 2);
    }
    return sumSqDiff / data.length;
  }

  /// Veri serisinin toplamını (Σ) hesaplar.
  static double sum(List<double> data) {
    return data.fold(0.0, (prev, element) => prev + element);
  }

  /// Veri serisinin kareleri toplamını (Σx²) hesaplar.
  static double sumOfSquares(List<double> data) {
    return data.fold(0.0, (prev, element) => prev + math.pow(element, 2));
  }

  /// Verilerin minimum değerini bulur.
  static double min(List<double> data) {
    if (data.isEmpty) return 0.0;
    return data.reduce(math.min);
  }

  /// Verilerin maksimum değerini bulur.
  static double max(List<double> data) {
    if (data.isEmpty) return 0.0;
    return data.reduce(math.max);
  }

  /// Veri serisinin genişliğini (Max - Min) bulur.
  static double range(List<double> data) {
    if (data.isEmpty) return 0.0;
    return max(data) - min(data);
  }
}
