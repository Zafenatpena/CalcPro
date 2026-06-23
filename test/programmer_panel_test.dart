import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:calcpro/features/calculator/presentation/widgets/programmer_panel.dart';
import 'package:calcpro/features/calculator/presentation/providers/programmer_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  Widget buildTestableWidget(Widget child) {
    return ProviderScope(
      child: MaterialApp(
        home: Scaffold(
          body: ScreenUtilInit(
            designSize: const Size(360, 690),
            builder: (context, _) => child,
          ),
        ),
      ),
    );
  }

  testWidgets('Programmer Modunda hata sonrasında AC basıldığında ekran temizlenmeli', (WidgetTester tester) async {
    // Programmer Panel'i yükle
    final container = ProviderContainer();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          home: Scaffold(
            body: ScreenUtilInit(
              designSize: const Size(360, 690),
              builder: (context, _) => const ProgrammerPanel(),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    print('Initial state: result = ${container.read(programmerProvider).result}, isError = ${container.read(programmerProvider).isError}');

    // Hata oluşturacak geçersiz bir giriş yap (örneğin sadece division "/" operatörü)
    final finderDiv = find.text('÷');
    expect(finderDiv, findsOneWidget);
    await tester.tap(finderDiv);
    await tester.pumpAndSettle();

    print('After division: result = ${container.read(programmerProvider).result}, isError = ${container.read(programmerProvider).isError}');

    // AC butonuna bas
    final finderAC = find.text('AC');
    expect(finderAC, findsOneWidget);
    await tester.tap(finderAC);
    await tester.pumpAndSettle();

    print('After AC: result = ${container.read(programmerProvider).result}, isError = ${container.read(programmerProvider).isError}');

    // Ekranda "Hata" yazısının kalmadığını ve sonucun "0" olduğunu doğrula
    expect(find.text('Hata'), findsNothing);
    expect(find.text('0'), findsWidgets);
  });
}
