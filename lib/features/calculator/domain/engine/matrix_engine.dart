/// Matris işlemlerini gerçekleştiren yardımcı motor sınıfı.
/// 2x2 ve 3x3 matrislerin toplama, çıkarma, çarpma, determinant ve transpoz işlemlerini destekler.
class MatrixEngine {
  MatrixEngine._();

  /// İki matrisi toplar.
  static List<List<double>> add(List<List<double>> a, List<List<double>> b) {
    final rows = a.length;
    final cols = a[0].length;
    final result = List.generate(rows, (_) => List.filled(cols, 0.0));

    for (int i = 0; i < rows; i++) {
      for (int j = 0; j < cols; j++) {
        result[i][j] = a[i][j] + b[i][j];
      }
    }
    return result;
  }

  /// İki matrisi çıkarır (a - b).
  static List<List<double>> subtract(List<List<double>> a, List<List<double>> b) {
    final rows = a.length;
    final cols = a[0].length;
    final result = List.generate(rows, (_) => List.filled(cols, 0.0));

    for (int i = 0; i < rows; i++) {
      for (int j = 0; j < cols; j++) {
        result[i][j] = a[i][j] - b[i][j];
      }
    }
    return result;
  }

  /// İki matrisi çarpar.
  static List<List<double>> multiply(List<List<double>> a, List<List<double>> b) {
    final rowsA = a.length;
    final colsA = a[0].length;
    final colsB = b[0].length;
    final result = List.generate(rowsA, (_) => List.filled(colsB, 0.0));

    for (int i = 0; i < rowsA; i++) {
      for (int j = 0; j < colsB; j++) {
        double sum = 0.0;
        for (int k = 0; k < colsA; k++) {
          sum += a[i][k] * b[k][j];
        }
        result[i][j] = sum;
      }
    }
    return result;
  }

  /// Matrisin transpozunu alır.
  static List<List<double>> transpose(List<List<double>> matrix) {
    final rows = matrix.length;
    final cols = matrix[0].length;
    final result = List.generate(cols, (_) => List.filled(rows, 0.0));

    for (int i = 0; i < rows; i++) {
      for (int j = 0; j < cols; j++) {
        result[j][i] = matrix[i][j];
      }
    }
    return result;
  }

  /// Matrisin determinantını rekürsif kofaktör açılımı yöntemiyle hesaplar.
  static double determinant(List<List<double>> matrix) {
    final n = matrix.length;
    if (n == 1) {
      return matrix[0][0];
    }
    if (n == 2) {
      // 2x2 Determinant: ad - bc
      return matrix[0][0] * matrix[1][1] - matrix[0][1] * matrix[1][0];
    }

    double det = 0.0;
    for (int j = 0; j < n; j++) {
      final sub = _getSubMatrix(matrix, 0, j);
      final sign = (j % 2 == 0) ? 1.0 : -1.0;
      det += sign * matrix[0][j] * determinant(sub);
    }
    return det;
  }

  /// Belirli bir satır ve sütunu çıkararak alt matrisi (minor) oluşturur.
  static List<List<double>> _getSubMatrix(List<List<double>> matrix, int excludingRow, int excludingCol) {
    final n = matrix.length;
    final sub = <List<double>>[];
    for (int i = 0; i < n; i++) {
      if (i == excludingRow) continue;
      final row = <double>[];
      for (int j = 0; j < n; j++) {
        if (j == excludingCol) continue;
        row.add(matrix[i][j]);
      }
      sub.add(row);
    }
    return sub;
  }
}
