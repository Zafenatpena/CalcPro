import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/engine/scientific_engine.dart';
import '../../domain/models/calculator_state.dart';
import '../../domain/models/calculation_result.dart';
import '../../data/history_repository.dart';
import '../../../../core/constants/app_strings.dart';

/// SQLite geçmiş deposunun sağlayıcısı.
final historyRepositoryProvider = Provider<HistoryRepository>((ref) {
  return HistoryRepository();
});

/// Bilimsel hesaplama motorunun Riverpod sağlayıcısı (provider).
final scientificEngineProvider = Provider<ScientificEngine>((ref) {
  return ScientificEngineImpl();
});

/// Hesap makinesi durum yönetimini sağlayan StateNotifier sağlayıcısı.
final calculatorProvider = StateNotifierProvider<CalculatorNotifier, CalculatorState>((ref) {
  final engine = ref.watch(scientificEngineProvider);
  final repository = ref.watch(historyRepositoryProvider);
  return CalculatorNotifier(engine, repository);
});

/// Hesap makinesi iş mantığını ve durum değişikliklerini yöneten sınıf.
class CalculatorNotifier extends StateNotifier<CalculatorState> {
  final ScientificEngine _engine;
  final HistoryRepository _repository;

  CalculatorNotifier(this._engine, this._repository) : super(const CalculatorState()) {
    _loadHistory();
  }

  /// Veritabanından geçmiş verilerini yükler.
  Future<void> _loadHistory() async {
    final list = await _repository.getHistory();
    state = state.copyWith(history: list);
  }

  /// Ekrandaki ifadeye karakter veya fonksiyon ekler.
  void append(String text) {
    String currentExpr = state.expression;
    
    // Eğer sonuçta bir hata varsa ve yeni karakter girilirse ekranı temizle
    if (state.isError) {
      clearAll();
      currentExpr = '';
    }

    // Fonksiyonların parantez ile eklenmesi kolaylığı
    final functions = [
      'sin', 'cos', 'tan', 'asin', 'acos', 'atan', 
      'sinh', 'cosh', 'tanh', 'ln', 'log', 'sqrt', 'abs', 'ceil', 'floor'
    ];

    if (functions.contains(text)) {
      currentExpr += '$text(';
    } else if (text == 'nCr' || text == 'nPr') {
      currentExpr += '$text(';
    } else {
      currentExpr += text;
    }

    state = state.copyWith(expression: currentExpr);
  }

  /// İfadedeki son karakteri siler (Backspace).
  void deleteLast() {
    if (state.expression.isEmpty) return;
    
    String currentExpr = state.expression;
    
    // Eğer en sonda "sin(", "cos(" vb. fonksiyonlar varsa topluca sil
    final functionsWithParen = [
      'sin(', 'cos(', 'tan(', 'asin(', 'acos(', 'atan(', 
      'sinh(', 'cosh(', 'tanh(', 'ln(', 'log(', 'sqrt(', 'abs(', 'ceil(', 'floor(', 'nCr(', 'nPr('
    ];

    bool deletedFunction = false;
    for (var func in functionsWithParen) {
      if (currentExpr.endsWith(func)) {
        currentExpr = currentExpr.substring(0, currentExpr.length - func.length);
        deletedFunction = true;
        break;
      }
    }

    if (!deletedFunction) {
      currentExpr = currentExpr.substring(0, currentExpr.length - 1);
    }

    state = state.copyWith(
      expression: currentExpr,
      isError: false,
    );
  }

  /// Ekranı ve geçici durumları temizler (AC).
  void clearAll() {
    state = state.copyWith(
      expression: '',
      result: '0',
      isError: false,
    );
  }

  /// Aktif ifadeyi hesaplar ve sonucu günceller.
  void evaluate() {
    if (state.expression.isEmpty) return;

    // Pi karakterini standart 'pi' kelimesiyle değiştirerek motor ile uyumlu hale getir
    String exprToEval = state.expression.replaceAll('π', 'pi');

    // Açık parantezlerin otomatik kapatılması (Kullanıcı kolaylığı)
    int openParens = 0;
    int closeParens = 0;
    for (int i = 0; i < exprToEval.length; i++) {
      if (exprToEval[i] == '(') openParens++;
      if (exprToEval[i] == ')') closeParens++;
    }
    if (openParens > closeParens) {
      exprToEval += ')' * (openParens - closeParens);
    }

    final result = _engine.evaluate(exprToEval, mode: state.angleMode);

    result.fold(
      (success) {
        // Gereksiz ondalık sıfırları temizle (Örn: 5.0 -> 5)
        String resStr = success.toString();
        if (resStr.contains('.')) {
          // Eğer çok küçük hassasiyette kayıp varsa yuvarla
          if (resStr.endsWith('.0')) {
            resStr = resStr.substring(0, resStr.length - 2);
          } else {
            // Ondalık kısmı gereksiz sıfırlardan arındır
            while (resStr.endsWith('0')) {
              resStr = resStr.substring(0, resStr.length - 1);
            }
            if (resStr.endsWith('.')) {
              resStr = resStr.substring(0, resStr.length - 1);
            }
          }
        }

        final newResult = CalculationResult(
          expression: state.expression,
          result: resStr,
          mode: state.activeMode,
          timestamp: DateTime.now().millisecondsSinceEpoch,
        );

        // Sonucu SQLite veritabanına ekle ve geçmişi güncelle
        _repository.insertHistory(newResult).then((_) {
          _loadHistory();
        });

        state = state.copyWith(
          result: resStr,
          isError: false,
        );
      },
      (error) {
        String errMsg = AppStrings.errUnknown;
        switch (error) {
          case CalcError.divisionByZero:
            errMsg = AppStrings.errDivisionByZero;
            break;
          case CalcError.domain:
            errMsg = AppStrings.errDomain;
            break;
          case CalcError.overflow:
            errMsg = AppStrings.errOverflow;
            break;
          case CalcError.parse:
            errMsg = AppStrings.errParse;
            break;
          case CalcError.factorialRange:
            errMsg = AppStrings.errFactorialRange;
            break;
          case CalcError.unknown:
            errMsg = AppStrings.errUnknown;
            break;
        }

        state = state.copyWith(
          result: errMsg,
          isError: true,
        );
      },
    );
  }

  /// Açı birimini değiştirir (DEG -> RAD -> GRAD).
  void toggleAngleMode() {
    AngleMode nextMode;
    switch (state.angleMode) {
      case AngleMode.degree:
        nextMode = AngleMode.radian;
        break;
      case AngleMode.radian:
        nextMode = AngleMode.gradian;
        break;
      case AngleMode.gradian:
        nextMode = AngleMode.degree;
        break;
    }
    state = state.copyWith(angleMode: nextMode);
    
    // Açı modu değiştiğinde ifadeyi yeniden hesapla (ekran doluysa)
    if (state.expression.isNotEmpty && !state.isError) {
      evaluate();
    }
  }

  /// Aktif hesap makinesi modunu ayarlar.
  void setMode(String mode) {
    state = state.copyWith(activeMode: mode);
  }

  // --- Hafıza Yuvası İşlemleri (M1-M5) ---

  /// Mevcut sonucu seçilen hafıza yuvasına yazar (MS).
  void memoryStore(int slotIndex) {
    if (slotIndex < 0 || slotIndex >= 5 || state.isError) return;
    final List<String> newMemory = List.from(state.memory);
    newMemory[slotIndex] = state.result;
    state = state.copyWith(memory: newMemory);
  }

  /// Seçilen hafıza yuvasındaki değeri ekrana ekler (MR).
  void memoryRecall(int slotIndex) {
    if (slotIndex < 0 || slotIndex >= 5) return;
    append(state.memory[slotIndex]);
  }

  /// Seçilen hafıza yuvasındaki değere mevcut sonucu ekler (M+).
  void memoryAdd(int slotIndex) {
    if (slotIndex < 0 || slotIndex >= 5 || state.isError) return;
    final List<String> newMemory = List.from(state.memory);
    double mVal = double.tryParse(newMemory[slotIndex]) ?? 0;
    double rVal = double.tryParse(state.result) ?? 0;
    newMemory[slotIndex] = (mVal + rVal).toString();
    state = state.copyWith(memory: newMemory);
  }

  /// Seçilen hafıza yuvasındaki değerden mevcut sonucu çıkarır (M-).
  void memorySubtract(int slotIndex) {
    if (slotIndex < 0 || slotIndex >= 5 || state.isError) return;
    final List<String> newMemory = List.from(state.memory);
    double mVal = double.tryParse(newMemory[slotIndex]) ?? 0;
    double rVal = double.tryParse(state.result) ?? 0;
    newMemory[slotIndex] = (mVal - rVal).toString();
    state = state.copyWith(memory: newMemory);
  }

  /// Seçilen hafıza yuvasını sıfırlar (MC).
  void memoryClear(int slotIndex) {
    if (slotIndex < 0 || slotIndex >= 5) return;
    final List<String> newMemory = List.from(state.memory);
    newMemory[slotIndex] = '0';
    state = state.copyWith(memory: newMemory);
  }

  /// Geçmiş listesini temizler.
  void clearHistory() async {
    await _repository.clearHistory();
    state = state.copyWith(history: const []);
  }
}
