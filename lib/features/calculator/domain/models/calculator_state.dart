import 'package:freezed_annotation/freezed_annotation.dart';
import '../engine/scientific_engine.dart';
import 'calculation_result.dart';

part 'calculator_state.freezed.dart';

/// Hesap makinesinin durumunu (state) temsil eden immutable veri modeli.
@freezed
class CalculatorState with _$CalculatorState {
  const factory CalculatorState({
    @Default('') String expression,                // Kullanıcının girdiği ifade
    @Default('0') String result,                    // Sonuç değeri veya hata açıklaması
    @Default(AngleMode.degree) AngleMode angleMode, // Aktif açı birimi (DEG, RAD, GRAD)
    @Default('standard') String activeMode,         // Aktif sekme/mod (standard, scientific vb.)
    @Default(['0', '0', '0', '0', '0']) List<String> memory, // Hafıza yuvaları M1-M5
    @Default([]) List<CalculationResult> history,   // Bellekteki son hesaplama geçmişi
    @Default(false) bool isError,                  // Sonucun hata olup olmadığı
  }) = _CalculatorState;
}
