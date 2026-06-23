import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:calcpro/main.dart';
import 'package:calcpro/features/calculator/data/history_repository.dart';
import 'package:calcpro/features/calculator/domain/models/calculation_result.dart';
import 'package:calcpro/features/calculator/presentation/providers/calculator_provider.dart';
import 'package:sqflite/sqflite.dart';

/// Test ortamı için SQLite bağımlılığı olmayan sahte (Mock) depo sınıfı.
class MockHistoryRepository implements HistoryRepository {
  final List<CalculationResult> _history = [];

  @override
  Database? get _database => null;

  @override
  set _database(Database? db) {}

  @override
  Future<Database> get database => throw UnimplementedError('Test sırasında gerçek veritabanı çağrılamaz.');

  @override
  Future<List<CalculationResult>> getHistory() async {
    return _history;
  }

  @override
  Future<int> insertHistory(CalculationResult result) async {
    _history.insert(0, result);
    return 1;
  }

  @override
  Future<int> clearHistory() async {
    _history.clear();
    return 0;
  }
}

void main() {
  testWidgets('CalcProApp arayüzü dikey modda başarıyla yükleniyor', (WidgetTester tester) async {
    // Test ortamı ekran boyutunu dikey moda (360x690) ayarla
    tester.view.physicalSize = const Size(360, 690);
    tester.view.devicePixelRatio = 1.0;

    // Uygulamayı sahte geçmiş deposuyla (Mock) başlat
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          historyRepositoryProvider.overrideWithValue(MockHistoryRepository()),
        ],
        child: const CalcProApp(),
      ),
    );

    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    // Arayüz çiziminin tamamlanmesini bekle
    await tester.pumpAndSettle();

    // Dikey modda AppBar başlığının ("CalcPro") ve sonuç ekranının ("0") çizildiğini doğrula
    expect(find.text('CalcPro'), findsWidgets);
    expect(find.text('0'), findsWidgets);
  });
}
