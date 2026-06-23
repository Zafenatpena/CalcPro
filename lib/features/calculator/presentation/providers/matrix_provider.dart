import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/engine/matrix_engine.dart';

part 'matrix_provider.freezed.dart';

/// Matris Hesaplayıcı durumunu (state) temsil eden immutable veri sınıfı.
@freezed
class MatrixState with _$MatrixState {
  const factory MatrixState({
    @Default(2) int size,                                    // Matris boyutu (2x2 veya 3x3)
    @Default([[0.0, 0.0], [0.0, 0.0]]) List<List<double>> matrixA, // Matris A verileri
    @Default([[0.0, 0.0], [0.0, 0.0]]) List<List<double>> matrixB, // Matris B verileri
    @Default('A') String activeMatrix,                       // Şu an odaklanılan matris ('A' veya 'B')
    @Default(0) int activeRow,                               // Odaklanılan hücre satırı
    @Default(0) int activeCol,                               // Odaklanılan hücre sütunu
    @Default('') String cellInputBuffer,                     // Hücre için giriş arabelleği (String olarak)
    List<List<double>>? resultMatrix,                        // Sonuç matrisi (varsa)
    double? resultScalar,                                    // Skaler sonuç değeri (örn: determinant için)
    String? errorMessage,                                    // Hata mesajı (varsa)
  }) = _MatrixState;
}

/// Matris işlemlerinin durumunu (state) yöneten notifier sağlayıcısı.
final matrixProvider = StateNotifierProvider<MatrixNotifier, MatrixState>((ref) {
  return MatrixNotifier();
});

class MatrixNotifier extends StateNotifier<MatrixState> {
  MatrixNotifier() : super(const MatrixState());

  /// Matris boyutunu (2, 3, 4, 5) olarak değiştirir ve matrisleri sıfırlar.
  void setSize(int size) {
    state = state.copyWith(
      size: size,
      matrixA: List.generate(size, (_) => List.filled(size, 0.0)),
      matrixB: List.generate(size, (_) => List.filled(size, 0.0)),
      activeRow: 0,
      activeCol: 0,
      activeMatrix: 'A',
      cellInputBuffer: '',
      resultMatrix: null,
      resultScalar: null,
      errorMessage: null,
    );
  }

  /// Aktif hücre odağını değiştirir.
  void setFocus(String matrix, int row, int col) {
    // Önceki hücrenin değerini arabellekten kaydet
    _saveBufferToActiveCell();

    // Yeni arabellek değerini ayarla
    final List<List<double>> targetMatrix = matrix == 'A' ? state.matrixA : state.matrixB;
    final currentVal = targetMatrix[row][col];
    
    state = state.copyWith(
      activeMatrix: matrix,
      activeRow: row,
      activeCol: col,
      cellInputBuffer: currentVal == 0.0 ? '' : currentVal.toString(),
    );
  }

  /// Özel sayı tuş takımından gelen girdileri işler (0-9, ., ±, DEL, AC).
  void handleKeyInput(String key) {
    String buffer = state.cellInputBuffer;
    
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
      // Rakam ekleme
      if (buffer == '0') {
        buffer = key;
      } else {
        buffer += key;
      }
    }

    state = state.copyWith(cellInputBuffer: buffer);
    _updateActiveCellWithValue(double.tryParse(buffer) ?? 0.0);
  }

  /// Hücre değerini günceller.
  void _updateActiveCellWithValue(double value) {
    if (state.activeMatrix == 'A') {
      final List<List<double>> newMatrix = state.matrixA.map((row) => List<double>.from(row)).toList();
      newMatrix[state.activeRow][state.activeCol] = value;
      state = state.copyWith(matrixA: newMatrix);
    } else {
      final List<List<double>> newMatrix = state.matrixB.map((row) => List<double>.from(row)).toList();
      newMatrix[state.activeRow][state.activeCol] = value;
      state = state.copyWith(matrixB: newMatrix);
    }
  }

  /// Arabellekteki değeri aktif hücreye kesinleştirir.
  void _saveBufferToActiveCell() {
    final val = double.tryParse(state.cellInputBuffer) ?? 0.0;
    _updateActiveCellWithValue(val);
  }

  /// A + B toplama işlemini yapar.
  void addMatrices() {
    _saveBufferToActiveCell();
    try {
      final res = MatrixEngine.add(state.matrixA, state.matrixB);
      state = state.copyWith(resultMatrix: res, resultScalar: null, errorMessage: null);
    } catch (e) {
      state = state.copyWith(errorMessage: 'Toplama hatası', resultMatrix: null, resultScalar: null);
    }
  }

  /// A - B çıkarma işlemini yapar.
  void subtractMatrices() {
    _saveBufferToActiveCell();
    try {
      final res = MatrixEngine.subtract(state.matrixA, state.matrixB);
      state = state.copyWith(resultMatrix: res, resultScalar: null, errorMessage: null);
    } catch (e) {
      state = state.copyWith(errorMessage: 'Çıkarma hatası', resultMatrix: null, resultScalar: null);
    }
  }

  /// A × B çarpma işlemini yapar.
  void multiplyMatrices() {
    _saveBufferToActiveCell();
    try {
      final res = MatrixEngine.multiply(state.matrixA, state.matrixB);
      state = state.copyWith(resultMatrix: res, resultScalar: null, errorMessage: null);
    } catch (e) {
      state = state.copyWith(errorMessage: 'Çarpma hatası', resultMatrix: null, resultScalar: null);
    }
  }

  /// A matrisinin determinantını hesaplar.
  void determinantA() {
    _saveBufferToActiveCell();
    try {
      final res = MatrixEngine.determinant(state.matrixA);
      state = state.copyWith(resultScalar: res, resultMatrix: null, errorMessage: null);
    } catch (e) {
      state = state.copyWith(errorMessage: 'Determinant hesaplanamadı', resultMatrix: null, resultScalar: null);
    }
  }

  /// B matrisinin determinantını hesaplar.
  void determinantB() {
    _saveBufferToActiveCell();
    try {
      final res = MatrixEngine.determinant(state.matrixB);
      state = state.copyWith(resultScalar: res, resultMatrix: null, errorMessage: null);
    } catch (e) {
      state = state.copyWith(errorMessage: 'Determinant hesaplanamadı', resultMatrix: null, resultScalar: null);
    }
  }

  /// A matrisinin transpozunu alır.
  void transposeA() {
    _saveBufferToActiveCell();
    try {
      final res = MatrixEngine.transpose(state.matrixA);
      state = state.copyWith(resultMatrix: res, resultScalar: null, errorMessage: null);
    } catch (e) {
      state = state.copyWith(errorMessage: 'Transpoz hatası', resultMatrix: null, resultScalar: null);
    }
  }

  /// B matrisinin transpozunu alır.
  void transposeB() {
    _saveBufferToActiveCell();
    try {
      final res = MatrixEngine.transpose(state.matrixB);
      state = state.copyWith(resultMatrix: res, resultScalar: null, errorMessage: null);
    } catch (e) {
      state = state.copyWith(errorMessage: 'Transpoz hatası', resultMatrix: null, resultScalar: null);
    }
  }

  /// Tüm matris hücre girdilerini temizler.
  void clearMatrices() {
    setSize(state.size);
  }

  /// Odağı bir sonraki hücreye kaydırır.
  void moveToNextCell() {
    _saveBufferToActiveCell();
    int nextCol = state.activeCol + 1;
    int nextRow = state.activeRow;
    String nextMatrix = state.activeMatrix;

    if (nextCol >= state.size) {
      nextCol = 0;
      nextRow++;
      if (nextRow >= state.size) {
        nextRow = 0;
        nextMatrix = state.activeMatrix == 'A' ? 'B' : 'A';
      }
    }
    setFocus(nextMatrix, nextRow, nextCol);
  }
}
