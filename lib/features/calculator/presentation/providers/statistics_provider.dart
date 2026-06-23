import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/engine/statistics_engine.dart';

part 'statistics_provider.freezed.dart';

/// İstatistik Modülü durumunu (state) temsil eden immutable veri sınıfı.
@freezed
class StatisticsState with _$StatisticsState {
  const factory StatisticsState({
    @Default([]) List<double> data,             // Kullanıcının girdiği veri serisi
    @Default('') String inputBuffer,            // Yeni sayı girmek için ara bellek
    @Default(0.0) double mean,                  // Aritmetik ortalama
    @Default(0.0) double median,                // Medyan
    @Default([]) List<double> modes,            // Mod listesi
    @Default(0.0) double sampleStdDev,          // Örneklem standart sapması
    @Default(0.0) double populationStdDev,      // Popülasyon standart sapması
    @Default(0.0) double sampleVariance,        // Örneklem varyansı
    @Default(0.0) double populationVariance,    // Popülasyon varyansı
    @Default(0.0) double min,                   // Minimum değer
    @Default(0.0) double max,                   // Maksimum değer
    @Default(0.0) double range,                 // Genişlik (Range)
    @Default(0.0) double sum,                   // Toplam (Σx)
    @Default(0.0) double sumSq,                 // Kareler toplamı (Σx²)
  }) = _StatisticsState;
}

/// İstatistik modülü işlemlerinin durumunu yöneten sağlayıcı.
final statisticsProvider = StateNotifierProvider<StatisticsNotifier, StatisticsState>((ref) {
  return StatisticsNotifier();
});

class StatisticsNotifier extends StateNotifier<StatisticsState> {
  StatisticsNotifier() : super(const StatisticsState());

  /// Klavyeden girilen karakterleri arabelleğe ekler.
  void handleKeyInput(String key) {
    String buffer = state.inputBuffer;

    if (key == 'AC') {
      buffer = '';
    } else if (key == 'DEL') {
      if (buffer.isNotEmpty) {
        buffer = buffer.substring(0, buffer.length - 1);
      }
    } else if (key == '±') {
      if (buffer.startsWith('-')) {
        buffer = buffer.substring(1);
      } else {
        buffer = '-$buffer';
      }
    } else if (key == '.') {
      if (!buffer.contains('.')) {
        buffer = buffer.isEmpty ? '0.' : '$buffer.';
      }
    } else {
      if (buffer == '0') {
        buffer = key;
      } else {
        buffer += key;
      }
    }

    state = state.copyWith(inputBuffer: buffer);
  }

  /// Arabellekteki sayıyı veri serisine ekler.
  void addValue() {
    if (state.inputBuffer.isEmpty) return;
    
    final double? val = double.tryParse(state.inputBuffer);
    if (val != null) {
      final List<double> newData = [...state.data, val];
      _updateStatistics(newData);
    }
  }

  /// Veri serisinden belirtilen indeksteki elemanı çıkarır.
  void removeValue(int index) {
    if (index < 0 || index >= state.data.length) return;
    final List<double> newData = List.from(state.data)..removeAt(index);
    _updateStatistics(newData);
  }

  /// Tüm veri serisini temizler.
  void clearAll() {
    state = const StatisticsState();
  }

  /// İstatistikleri yeniden hesaplar ve durumu günceller.
  void _updateStatistics(List<double> data) {
    if (data.isEmpty) {
      state = const StatisticsState();
      return;
    }

    state = state.copyWith(
      data: data,
      inputBuffer: '',
      mean: StatisticsEngine.mean(data),
      median: StatisticsEngine.median(data),
      modes: StatisticsEngine.mode(data),
      sampleStdDev: StatisticsEngine.sampleStdDev(data),
      populationStdDev: StatisticsEngine.populationStdDev(data),
      sampleVariance: StatisticsEngine.sampleVariance(data),
      populationVariance: StatisticsEngine.populationVariance(data),
      min: StatisticsEngine.min(data),
      max: StatisticsEngine.max(data),
      range: StatisticsEngine.range(data),
      sum: StatisticsEngine.sum(data),
      sumSq: StatisticsEngine.sumOfSquares(data),
    );
  }
}
