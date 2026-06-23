import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/engine/programmer_engine.dart';

part 'programmer_provider.freezed.dart';

/// Programcı (Programmer) Modu durumunu temsil eden immutable veri sınıfı.
@freezed
class ProgrammerState with _$ProgrammerState {
  const factory ProgrammerState({
    @Default(10) int radix,                   // Aktif giriş tabanı (16: HEX, 10: DEC, 8: OCT, 2: BIN)
    @Default('') String expression,            // Girilen ifade (Örn: "A5 + 10")
    @Default('0') String result,               // Sonuç değeri (seçili tabanda gösterilir)
    @Default('0') String hexVal,               // HEX tabanındaki değeri
    @Default('0') String decVal,               // DEC tabanındaki değeri
    @Default('0') String octVal,               // OCT tabanındaki değeri
    @Default('0') String binVal,               // BIN tabanındaki değeri
    @Default(false) bool isError,             // Hata durumu var mı?
  }) = _ProgrammerState;
}

/// Programcı modu durum yöneticisi sağlayıcısı.
final programmerProvider = StateNotifierProvider<ProgrammerNotifier, ProgrammerState>((ref) {
  return ProgrammerNotifier();
});

class ProgrammerNotifier extends StateNotifier<ProgrammerState> {
  ProgrammerNotifier() : super(const ProgrammerState());

  /// Aktif giriş tabanını (HEX, DEC, OCT, BIN) ayarlar.
  void setRadix(int radix) {
    state = state.copyWith(radix: radix);
    _updateAllRepresentations();
  }

  /// Karakter veya bitsel operatör ekler.
  void append(String text) {
    String currentExpr = state.expression;

    if (state.isError) {
      clearAll();
      currentExpr = '';
    }

    currentExpr += text;
    state = state.copyWith(expression: currentExpr);
    _calculateExpression();
  }

  /// Son karakteri siler (Backspace).
  void deleteLast() {
    if (state.expression.isEmpty) return;

    String currentExpr = state.expression;
    // << veya >> operatörü kontrolü
    if (currentExpr.endsWith('<<') || currentExpr.endsWith('>>')) {
      currentExpr = currentExpr.substring(0, currentExpr.length - 2);
    } else {
      currentExpr = currentExpr.substring(0, currentExpr.length - 1);
    }

    state = state.copyWith(expression: currentExpr);
    _calculateExpression();
  }

  /// Tüm girdileri temizler.
  void clearAll() {
    state = state.copyWith(
      expression: '',
      result: '0',
      hexVal: '0',
      decVal: '0',
      octVal: '0',
      binVal: '0',
      isError: false,
    );
  }

  /// İfadeyi hesaplar ve taban gösterimlerini günceller.
  void _calculateExpression() {
    if (state.expression.trim().isEmpty) {
      clearAll();
      return;
    }

    try {
      final BigInt val = ProgrammerEngine.evaluateSafe(state.expression, state.radix);
      _updateAllRepresentationsWithValue(val);
    } catch (e) {
      state = state.copyWith(
        result: 'Hata',
        isError: true,
      );
    }
  }

  /// Değer üzerinden tüm taban gösterimlerini günceller.
  void _updateAllRepresentationsWithValue(BigInt val) {
    state = state.copyWith(
      hexVal: val.toRadixString(16).toUpperCase(),
      decVal: val.toRadixString(10),
      octVal: val.toRadixString(8),
      binVal: val.toRadixString(2),
      isError: false,
      result: val.toRadixString(state.radix).toUpperCase(),
    );
  }

  /// Taban değişimlerinde mevcut sonucu yeni tabanlarda gösterir.
  void _updateAllRepresentations() {
    if (state.isError || state.expression.isEmpty) return;
    try {
      // Mevcut seçili tabandaki sonucu BigInt olarak ayrıştırıp katsayıları güncelle
      final BigInt val = BigInt.parse(state.result, radix: state.radix);
      _updateAllRepresentationsWithValue(val);
    } catch (_) {}
  }
}
