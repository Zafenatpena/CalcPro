import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import 'calculator_screen.dart';
import '../../../unit_converter/presentation/unit_converter_screen.dart';
import '../../../constants_table/presentation/constants_screen.dart';
import '../widgets/history_panel.dart';

/// Alt navigasyon indeksini yöneten Riverpod sağlayıcısı.
final navigationProvider = StateProvider<int>((ref) => 0);

/// Uygulamanın ana navigasyon sarmalayıcı ekranı.
/// Material 3 NavigationBar ile Hesap Makinesi, Birim Dönüştürücü ve Sabitler arasında geçiş sağlar.
class MainNavigationScreen extends ConsumerWidget {
  const MainNavigationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeIndex = ref.watch(navigationProvider);

    // Navigasyona ait ekranların listesi
    final List<Widget> screens = [
      const CalculatorScreen(),
      const UnitConverterScreen(),
      const ConstantsScreen(),
      const Scaffold(
        body: SafeArea(
          child: HistoryPanel(), // Geçmiş panelini tam ekran olarak gösterir
        ),
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: activeIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          indicatorColor: AppColors.accentBlue.withOpacity(0.2),
          labelTextStyle: MaterialStateProperty.resolveWith((states) {
            if (states.contains(MaterialState.selected)) {
              return const TextStyle(fontFamily: 'Outfit', color: AppColors.accentBlue, fontWeight: FontWeight.bold);
            }
            return const TextStyle(fontFamily: 'Outfit', color: AppColors.textSecondary);
          }),
        ),
        child: NavigationBar(
          selectedIndex: activeIndex,
          onDestinationSelected: (index) {
            ref.read(navigationProvider.notifier).state = index;
          },
          backgroundColor: AppColors.darkSurface,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.calculate_outlined),
              selectedIcon: Icon(Icons.calculate, color: AppColors.accentBlue),
              label: 'Hesapla',
            ),
            NavigationDestination(
              icon: Icon(Icons.swap_horiz_outlined),
              selectedIcon: Icon(Icons.swap_horiz, color: AppColors.accentBlue),
              label: 'Dönüştür',
            ),
            NavigationDestination(
              icon: Icon(Icons.table_rows_outlined),
              selectedIcon: Icon(Icons.table_rows, color: AppColors.accentBlue),
              label: 'Sabitler',
            ),
            NavigationDestination(
              icon: Icon(Icons.history_outlined),
              selectedIcon: Icon(Icons.history, color: AppColors.accentBlue),
              label: 'Geçmiş',
            ),
          ],
        ),
      ),
    );
  }
}
