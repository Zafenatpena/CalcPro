import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/theme/app_theme.dart';
import 'features/calculator/presentation/screens/main_navigation_screen.dart';
import 'features/calculator/presentation/providers/settings_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    const ProviderScope(
      child: CalcProApp(),
    ),
  );
}

/// CalcPro uygulamasının ana başlangıç widget'ı.
class CalcProApp extends ConsumerWidget {
  const CalcProApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeThemeMode = ref.watch(themeProvider);

    // Responsive tasarım için ScreenUtil başlatılması (Dikey tasarım baz alınmıştır)
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'CalcPro',
          themeMode: activeThemeMode,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          home: const MainNavigationScreen(),
        );
      },
    );
  }
}

