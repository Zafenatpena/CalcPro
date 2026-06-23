/// Veritabanı geçmiş kaydını temsil eden model sınıfı.
class CalculationResult {
  final int? id;
  final String expression; // Hesaplanan ifade (örn: "sin(30)")
  final String result;     // Sonuç değeri veya hata metni (örn: "0.5")
  final String mode;       // Hesaplama modu (örn: "standard", "scientific")
  final int timestamp;     // Unix zaman damgası (milisaniye cinsinden)

  const CalculationResult({
    this.id,
    required this.expression,
    required this.result,
    required this.mode,
    required this.timestamp,
  });

  /// Map verisinden model nesnesi oluşturur. (SQLite okuma için)
  factory CalculationResult.fromMap(Map<String, dynamic> map) {
    return CalculationResult(
      id: map['id'] as int?,
      expression: map['expression'] as String,
      result: map['result'] as String,
      mode: map['mode'] as String,
      timestamp: map['timestamp'] as int,
    );
  }

  /// Model nesnesini Map verisine dönüştürür. (SQLite yazma için)
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'expression': expression,
      'result': result,
      'mode': mode,
      'timestamp': timestamp,
    };
  }
}
