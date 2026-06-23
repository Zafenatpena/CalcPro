import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../providers/calculator_provider.dart';
import '../widgets/display_panel.dart';
import '../widgets/button_grid.dart';
import '../widgets/history_panel.dart';
import '../widgets/calc_button.dart';
import '../widgets/matrix_panel.dart';
import '../widgets/statistics_panel.dart';
import '../widgets/programmer_panel.dart';
import 'main_navigation_screen.dart';
import '../providers/settings_provider.dart';

/// CalcPro ana hesap makinesi ekranı.
class CalculatorScreen extends ConsumerWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(calculatorProvider);
    final notifier = ref.read(calculatorProvider.notifier);

    // Cihaz yönünü kontrol et (Dikey / Yatay)
    final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      appBar: isLandscape
          ? null // Yatay modda minimal ekran için AppBar'ı kaldır
          : AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              title: Text(
                AppStrings.appName,
                style: TextStyle(
                  fontFamily: 'Outfit',
                  color: Theme.of(context).brightness == Brightness.dark ? AppColors.textPrimary : AppColors.lightTextPrimary,
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              actions: [
                // Ayarlar İkonu (Gerektiğinde tema değiştirmek için)
                IconButton(
                  icon: Icon(Icons.settings_outlined, color: Theme.of(context).brightness == Brightness.dark ? AppColors.textSecondary : AppColors.lightTextSecondary),
                  onPressed: () {
                    // Ayarlar dialogu veya tema toggle tetiklenebilir
                    _showSettingsDialog(context, ref);
                  },
                ),
              ],
            ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          child: isLandscape
              ? _buildLandscapeLayout(context, ref, state, notifier)
              : _buildPortraitLayout(context, ref, state, notifier),
        ),
      ),
    );
  }

  /// Dikey Ekran Düzeni (Portrait)
  Widget _buildPortraitLayout(
    BuildContext context,
    WidgetRef ref,
    dynamic state,
    CalculatorNotifier notifier,
  ) {
    final activeMode = state.activeMode;
    final isStandardOrScientific = activeMode == 'standard' || activeMode == 'scientific';

    return Column(
      children: [
        if (isStandardOrScientific) ...[
          // 1. Ekran Gösterge Paneli
          DisplayPanel(
            expression: state.expression,
            result: state.result,
            angleMode: state.angleMode,
            activeMode: state.activeMode,
            isError: state.isError,
          ),
          SizedBox(height: 12.h),

          // 2. Alt Bilgi/Eylem Çubuğu (ANS, Geçmiş, Kopyala)
          _buildActionUtilityBar(context, state, notifier),
          SizedBox(height: 8.h),
        ],

        // 3. Mod Tab Bar (STD | SCI | vb.)
        _buildModTabBar(ref, state, notifier),
        SizedBox(height: 12.h),

        // 4. Aktif Panel
        Expanded(
          child: _buildActivePanel(context, activeMode),
        ),
      ],
    );
  }

  /// Yatay Ekran Düzeni (Landscape)
  Widget _buildLandscapeLayout(
    BuildContext context,
    WidgetRef ref,
    dynamic state,
    CalculatorNotifier notifier,
  ) {
    final activeMode = state.activeMode;
    final isStandardOrScientific = activeMode == 'standard' || activeMode == 'scientific';

    if (!isStandardOrScientific) {
      return Column(
        children: [
          // Mod Tab Bar (STD | SCI | vb.)
          _buildModTabBar(ref, state, notifier),
          SizedBox(height: 6.h),
          Expanded(
            child: _buildActivePanel(context, activeMode),
          ),
        ],
      );
    }

    return Column(
      children: [
        // 1. Tam genişlikte Display Panel
        SizedBox(
          height: 110.h,
          child: DisplayPanel(
            expression: state.expression,
            result: state.result,
            angleMode: state.angleMode,
            activeMode: state.activeMode,
            isError: state.isError,
          ),
        ),
        SizedBox(height: 6.h),

        // 2. Sol (Standart Sayı Tuşları) ve Sağ (Bilimsel Fonksiyon Tuşları) Side-by-Side Izgara
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Sol Kısım: Sayısal Tuş Takımı
              Expanded(
                flex: 5,
                child: Column(
                  children: [
                    _buildLandscapeRow([
                      _buildKey('AC', AppColors.functionColor, AppColors.errorColor, notifier.clearAll),
                      _buildKey('(', AppColors.functionColor, AppColors.functionText, () => notifier.append('(')),
                      _buildKey(')', AppColors.functionColor, AppColors.functionText, () => notifier.append(')')),
                      _buildKey('÷', AppColors.operatorColor, AppColors.operatorText, () => notifier.append('÷')),
                    ]),
                    _buildLandscapeRow([
                      _buildKey('7', AppColors.numberColor, AppColors.numberText, () => notifier.append('7')),
                      _buildKey('8', AppColors.numberColor, AppColors.numberText, () => notifier.append('8')),
                      _buildKey('9', AppColors.numberColor, AppColors.numberText, () => notifier.append('9')),
                      _buildKey('×', AppColors.operatorColor, AppColors.operatorText, () => notifier.append('×')),
                    ]),
                    _buildLandscapeRow([
                      _buildKey('4', AppColors.numberColor, AppColors.numberText, () => notifier.append('4')),
                      _buildKey('5', AppColors.numberColor, AppColors.numberText, () => notifier.append('5')),
                      _buildKey('6', AppColors.numberColor, AppColors.numberText, () => notifier.append('6')),
                      _buildKey('-', AppColors.operatorColor, AppColors.operatorText, () => notifier.append('-')),
                    ]),
                    _buildLandscapeRow([
                      _buildKey('1', AppColors.numberColor, AppColors.numberText, () => notifier.append('1')),
                      _buildKey('2', AppColors.numberColor, AppColors.numberText, () => notifier.append('2')),
                      _buildKey('3', AppColors.numberColor, AppColors.numberText, () => notifier.append('3')),
                      _buildKey('+', AppColors.operatorColor, AppColors.operatorText, () => notifier.append('+')),
                    ]),
                    _buildLandscapeRow([
                      _buildKey('±', AppColors.numberColor, AppColors.numberText, () => notifier.append('-')),
                      _buildKey('0', AppColors.numberColor, AppColors.numberText, () => notifier.append('0')),
                      _buildKey('.', AppColors.numberColor, AppColors.numberText, () => notifier.append('.')),
                      _buildKey('=', AppColors.accentBlue, AppColors.darkBackground, notifier.evaluate),
                    ]),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              // Sağ Kısım: Bilimsel Fonksiyonlar
              Expanded(
                flex: 6,
                child: Column(
                  children: [
                    _buildLandscapeRow([
                      _buildKey('DEG/RAD', AppColors.functionColor, AppColors.operatorColor, notifier.toggleAngleMode, fontSize: 11),
                      _buildKey('sin', AppColors.functionColor, AppColors.functionText, () => notifier.append('sin'), fontSize: 13),
                      _buildKey('cos', AppColors.functionColor, AppColors.functionText, () => notifier.append('cos'), fontSize: 13),
                      _buildKey('tan', AppColors.functionColor, AppColors.functionText, () => notifier.append('tan'), fontSize: 13),
                      _buildKey('π', AppColors.functionColor, AppColors.accentBlue, () => notifier.append('π')),
                    ]),
                    _buildLandscapeRow([
                      _buildKey('asin', AppColors.functionColor, AppColors.functionText, () => notifier.append('asin'), fontSize: 13),
                      _buildKey('acos', AppColors.functionColor, AppColors.functionText, () => notifier.append('acos'), fontSize: 13),
                      _buildKey('atan', AppColors.functionColor, AppColors.functionText, () => notifier.append('atan'), fontSize: 13),
                      _buildKey('e', AppColors.functionColor, AppColors.accentBlue, () => notifier.append('e')),
                      _buildKey('xʸ', AppColors.functionColor, AppColors.functionText, () => notifier.append('^')),
                    ]),
                    _buildLandscapeRow([
                      _buildKey('sinh', AppColors.functionColor, AppColors.functionText, () => notifier.append('sinh'), fontSize: 13),
                      _buildKey('cosh', AppColors.functionColor, AppColors.functionText, () => notifier.append('cosh'), fontSize: 13),
                      _buildKey('tanh', AppColors.functionColor, AppColors.functionText, () => notifier.append('tanh'), fontSize: 13),
                      _buildKey('ln', AppColors.functionColor, AppColors.functionText, () => notifier.append('ln')),
                      _buildKey('log', AppColors.functionColor, AppColors.functionText, () => notifier.append('log')),
                    ]),
                    _buildLandscapeRow([
                      _buildKey('√', AppColors.functionColor, AppColors.functionText, () => notifier.append('sqrt')),
                      _buildKey('x²', AppColors.functionColor, AppColors.functionText, () => notifier.append('^2')),
                      _buildKey('x³', AppColors.functionColor, AppColors.functionText, () => notifier.append('^3')),
                      _buildKey('mod', AppColors.functionColor, AppColors.functionText, () => notifier.append('%'), fontSize: 13),
                      _buildKey('n!', AppColors.functionColor, AppColors.functionText, () => notifier.append('!'), fontSize: 13),
                    ]),
                    _buildLandscapeRow([
                      _buildKey('nCr', AppColors.functionColor, AppColors.functionText, () => notifier.append('nCr'), fontSize: 13),
                      _buildKey('nPr', AppColors.functionColor, AppColors.functionText, () => notifier.append('nPr'), fontSize: 13),
                      _buildKey('GEÇMİŞ', AppColors.functionColor, AppColors.accentBlue, () => _openHistoryPanel(context), fontSize: 11),
                      _buildKey('SİL', AppColors.functionColor, AppColors.functionText, notifier.deleteLast, icon: Icons.backspace_outlined),
                      _buildKey('ANS', AppColors.accentBlue, AppColors.darkBackground, () => notifier.append(state.result)),
                    ]),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Aktif hesap makinesi moduna göre doğru paneli çizer.
  Widget _buildActivePanel(BuildContext context, String activeMode) {
    switch (activeMode) {
      case 'matrix':
        return const MatrixPanel();
      case 'statistics':
        return const StatisticsPanel();
      case 'programmer':
        return const ProgrammerPanel();
      case 'standard':
      case 'scientific':
      default:
        return ButtonGrid(activeMode: activeMode);
    }
  }

  /// Yatay satır oluşturma yardımcısı
  Widget _buildLandscapeRow(List<Widget> children) {
    return Expanded(
      child: Row(
        children: children,
      ),
    );
  }

  /// Yatay buton oluşturma yardımcısı
  Widget _buildKey(String text, Color bg, Color textCol, VoidCallback onTap, {IconData? icon, double fontSize = 16}) {
    return CalcButton(
      text: text,
      icon: icon,
      backgroundColor: bg,
      textColor: textCol,
      fontSize: fontSize,
      onTap: onTap,
    );
  }

  /// Alt Bilgi Eylem Çubuğu
  Widget _buildActionUtilityBar(BuildContext context, dynamic state, CalculatorNotifier notifier) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Açı Birimi Değiştirici
          TextButton.icon(
            icon: const Icon(Icons.swap_horiz, size: 16, color: AppColors.accentBlue),
            label: Text(
              state.angleMode.toString().split('.').last.toUpperCase(),
              style: TextStyle(fontFamily: 'Outfit', color: AppColors.accentBlue, fontSize: 14.sp),
            ),
            onPressed: notifier.toggleAngleMode,
          ),
          Row(
            children: [
              // ANS Butonu
              TextButton(
                onPressed: () {
                  if (state.result != '0' && !state.isError) {
                    notifier.append(state.result);
                  }
                },
                child: Text(
                  'ANS',
                  style: TextStyle(fontFamily: 'Outfit', color: AppColors.operatorColor, fontSize: 14.sp, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(width: 8.w),
              // Geçmiş Butonu
              IconButton(
                icon: const Icon(Icons.history, color: AppColors.textSecondary),
                onPressed: () => _openHistoryPanel(context),
              ),
              // Kopyala Butonu
              IconButton(
                icon: const Icon(Icons.copy_all, color: AppColors.textSecondary),
                onPressed: () {
                  if (state.result.isNotEmpty && !state.isError) {
                    Clipboard.setData(ClipboardData(text: state.result));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Sonuç panoya kopyalandı.'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Özelleştirilmiş Mod Seçim Barı (STD | SCI | STAT | PROG | CONV | CONST)
  Widget _buildModTabBar(WidgetRef ref, dynamic state, CalculatorNotifier notifier) {
    final modes = [
      {'id': 'standard', 'label': 'STD'},
      {'id': 'scientific', 'label': 'SCI'},
      {'id': 'statistics', 'label': 'STAT'},
      {'id': 'matrix', 'label': 'MAT'},
      {'id': 'programmer', 'label': 'PROG'},
      {'id': 'unit_converter', 'label': 'CONV'},
      {'id': 'constants', 'label': 'CONST'},
    ];

    return SizedBox(
      height: 38.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: modes.length,
        itemBuilder: (context, index) {
          final mode = modes[index];
          final isSelected = state.activeMode == mode['id'];
          final isDark = Theme.of(context).brightness == Brightness.dark;
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: ChoiceChip(
              label: Text(
                mode['label']!,
                style: TextStyle(
                  fontFamily: 'Outfit',
                  color: isSelected 
                      ? AppColors.darkBackground 
                      : (isDark ? AppColors.textSecondary : AppColors.lightTextSecondary),
                  fontWeight: FontWeight.bold,
                  fontSize: 13.sp,
                ),
              ),
              selected: isSelected,
              selectedColor: isDark ? AppColors.accentBlue : AppColors.accentBlueDark,
              backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurfaceVariant,
              checkmarkColor: Colors.transparent,
              showCheckmark: false,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
                side: BorderSide(
                  color: isSelected 
                      ? (isDark ? AppColors.accentBlue : AppColors.accentBlueDark) 
                      : (isDark ? AppColors.textSecondary.withOpacity(0.1) : AppColors.lightTextSecondary.withOpacity(0.1)),
                  width: 1,
                ),
              ),
              onSelected: (selected) {
                if (selected) {
                  final modeId = mode['id']!;
                  if (modeId == 'unit_converter') {
                    // Birim dönüştürücü sekmesine yönlendir (Tab index = 1)
                    ref.read(navigationProvider.notifier).state = 1;
                    // Modu varsayılan standart moda sıfırla
                    notifier.setMode('standard');
                  } else if (modeId == 'constants') {
                    // Fiziksel sabitler sekmesine yönlendir (Tab index = 2)
                    ref.read(navigationProvider.notifier).state = 2;
                    // Modu varsayılan standart moda sıfırla
                    notifier.setMode('standard');
                  } else {
                    notifier.setMode(modeId);
                  }
                }
              },
            ),
          );
        },
      ),
    );
  }

  /// Geçmiş panelini açar
  void _openHistoryPanel(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return const HistoryPanel();
      },
    );
  }

  /// Ayarlar kutusunu açar
  void _showSettingsDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) {
        return Consumer(
          builder: (context, ref, child) {
            final themeMode = ref.watch(themeProvider);
            final isDark = themeMode == ThemeMode.dark;
            final isDarkTheme = Theme.of(context).brightness == Brightness.dark;

            return AlertDialog(
              backgroundColor: isDarkTheme ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant,
              title: Text(
                'Ayarlar & Hakkında',
                style: TextStyle(
                  fontFamily: 'Outfit',
                  color: isDarkTheme ? AppColors.textPrimary : AppColors.lightTextPrimary,
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Karanlık Tema',
                        style: TextStyle(
                          fontFamily: 'Outfit',
                          color: isDarkTheme ? AppColors.textPrimary : AppColors.lightTextPrimary,
                        ),
                      ),
                      Switch(
                        value: isDark,
                        activeColor: AppColors.accentBlue,
                        onChanged: (val) {
                          ref.read(themeProvider.notifier).toggleTheme();
                        },
                      ),
                    ],
                  ),
                  Divider(color: isDarkTheme ? AppColors.textSecondary.withOpacity(0.2) : AppColors.lightTextSecondary.withOpacity(0.2)),
                  Text(
                    'CalcPro v1.0\n\nMühendisler ve Araştırmacılar için Profesyonel Bilimsel Hesap Makinesi.\n\nYazar: Hasan SARIIŞIK',
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      color: isDarkTheme ? AppColors.textSecondary : AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    'Kapat',
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      color: isDarkTheme ? AppColors.accentBlue : AppColors.accentBlueDark,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

