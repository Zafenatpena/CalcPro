import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../domain/unit_converter_engine.dart';
import '../../calculator/presentation/widgets/calc_button.dart';

/// Birim Dönüştürücü durum modeli.
class UnitConverterState {
  final String category;
  final String fromUnit;
  final String toUnit;
  final String inputBuffer;
  final double result;

  const UnitConverterState({
    required this.category,
    required this.fromUnit,
    required this.toUnit,
    required this.inputBuffer,
    required this.result,
  });

  UnitConverterState copyWith({
    String? category,
    String? fromUnit,
    String? toUnit,
    String? inputBuffer,
    double? result,
  }) {
    return UnitConverterState(
      category: category ?? this.category,
      fromUnit: fromUnit ?? this.fromUnit,
      toUnit: toUnit ?? this.toUnit,
      inputBuffer: inputBuffer ?? this.inputBuffer,
      result: result ?? this.result,
    );
  }
}

/// Birim dönüştürücü işlemlerini yöneten Notifier.
class UnitConverterNotifier extends StateNotifier<UnitConverterState> {
  UnitConverterNotifier()
      : super(const UnitConverterState(
          category: 'Uzunluk',
          fromUnit: 'm',
          toUnit: 'km',
          inputBuffer: '1',
          result: 0.001,
        ));

  /// Dönüşüm kategorisini değiştirir.
  void setCategory(String category) {
    final defaultUnits = UnitConverterEngine.units[category]!;
    state = state.copyWith(
      category: category,
      fromUnit: defaultUnits[0],
      toUnit: defaultUnits.length > 1 ? defaultUnits[1] : defaultUnits[0],
      inputBuffer: '1',
      result: 1.0,
    );
    _calculateConversion();
  }

  /// Kaynak birimi ayarlar.
  void setFromUnit(String unit) {
    state = state.copyWith(fromUnit: unit);
    _calculateConversion();
  }

  /// Hedef birimi ayarlar.
  void setToUnit(String unit) {
    state = state.copyWith(toUnit: unit);
    _calculateConversion();
  }

  /// Sanal klavye girdilerini işler.
  void handleKeyInput(String key) {
    String buffer = state.inputBuffer;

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
      if (buffer == '0') {
        buffer = key;
      } else {
        buffer += key;
      }
    }

    state = state.copyWith(inputBuffer: buffer);
    _calculateConversion();
  }

  /// Dönüşümü gerçekleştirir.
  void _calculateConversion() {
    if (state.inputBuffer.isEmpty) {
      state = state.copyWith(result: 0.0);
      return;
    }

    final double val = double.tryParse(state.inputBuffer) ?? 0.0;
    try {
      final double res = UnitConverterEngine.convert(
        val,
        state.category,
        state.fromUnit,
        state.toUnit,
      );
      state = state.copyWith(result: res);
    } catch (_) {
      state = state.copyWith(result: 0.0);
    }
  }
}

/// Birim dönüştürücü sağlayıcısı (provider).
final unitConverterProvider =
    StateNotifierProvider<UnitConverterNotifier, UnitConverterState>((ref) {
  return UnitConverterNotifier();
});

/// Birim dönüştürücü ekranı.
class UnitConverterScreen extends ConsumerWidget {
  const UnitConverterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(unitConverterProvider);
    final notifier = ref.read(unitConverterProvider.notifier);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Birim Dönüştürücü',
          style: TextStyle(
            fontFamily: 'Outfit',
            color: isDark ? AppColors.textPrimary : AppColors.lightTextPrimary,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: Column(
            children: [
              // 1. Kategori Seçimi (Yatay Liste)
              _buildCategorySelector(context, state, notifier),
              SizedBox(height: 16.h),

              // 2. Çift Giriş / Çıkış Paneli
              Expanded(
                flex: 5,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildConversionCard(
                        context: context,
                        title: 'KAYNAK DEĞER',
                        valueStr: state.inputBuffer.isEmpty ? '0' : state.inputBuffer,
                        selectedUnit: state.fromUnit,
                        units: UnitConverterEngine.units[state.category]!,
                        onUnitChanged: (val) => notifier.setFromUnit(val!),
                        isSource: true,
                      ),
                      SizedBox(height: 12.h),
                      Icon(Icons.swap_vert, color: isDark ? AppColors.accentBlue : AppColors.accentBlueDark, size: 28.r),
                      SizedBox(height: 12.h),
                      _buildConversionCard(
                        context: context,
                        title: 'HEDEF DEĞER',
                        valueStr: state.result % 1 == 0 
                            ? state.result.toInt().toString() 
                            : (state.result.toString().length > 10 
                                ? state.result.toStringAsExponential(4) 
                                : state.result.toString()),
                        selectedUnit: state.toUnit,
                        units: UnitConverterEngine.units[state.category]!,
                        onUnitChanged: (val) => notifier.setToUnit(val!),
                        isSource: false,
                      ),
                    ],
                  ),
                ),
              ),

              // 3. Sanal Sayısal Tuş Takımı
              Container(
                padding: EdgeInsets.only(top: 8.h),
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: (isDark ? AppColors.textSecondary : AppColors.lightTextSecondary).withOpacity(0.1))),
                ),
                child: _buildNumericKeypad(context, notifier),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Kategori Seçim Listesi
  Widget _buildCategorySelector(BuildContext context, UnitConverterState state, UnitConverterNotifier notifier) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      height: 38.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: UnitConverterEngine.categories.length,
        itemBuilder: (context, index) {
          final cat = UnitConverterEngine.categories[index];
          final isSelected = state.category == cat;
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: ChoiceChip(
              label: Text(
                cat,
                style: TextStyle(
                  fontFamily: 'Outfit',
                  color: isSelected 
                      ? AppColors.darkBackground 
                      : (isDark ? AppColors.textSecondary : AppColors.lightTextSecondary),
                  fontWeight: FontWeight.bold,
                  fontSize: 12.sp,
                ),
              ),
              selected: isSelected,
              selectedColor: isDark ? AppColors.accentBlue : AppColors.accentBlueDark,
              backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurfaceVariant,
              showCheckmark: false,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
                side: BorderSide(
                  color: isSelected 
                      ? (isDark ? AppColors.accentBlue : AppColors.accentBlueDark) 
                      : (isDark ? AppColors.textSecondary.withOpacity(0.1) : AppColors.lightTextSecondary.withOpacity(0.1)),
                ),
              ),
              onSelected: (selected) {
                if (selected) notifier.setCategory(cat);
              },
            ),
          );
        },
      ),
    );
  }

  /// Dönüşüm Girdi ve Çıktı Kartı
  Widget _buildConversionCard({
    required BuildContext context,
    required String title,
    required String valueStr,
    required String selectedUnit,
    required List<String> units,
    required ValueChanged<String?> onUnitChanged,
    required bool isSource,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isSource 
              ? (isDark ? AppColors.accentBlue : AppColors.accentBlueDark).withOpacity(0.15) 
              : AppColors.operatorColor.withOpacity(0.15),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Sayı Değeri
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Outfit', 
                    color: isDark ? AppColors.textSecondary : AppColors.lightTextSecondary, 
                    fontSize: 11.sp
                  ),
                ),
                SizedBox(height: 6.h),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Text(
                    valueStr,
                    style: TextStyle(
                      fontFamily: 'JetBrains Mono',
                      color: isSource 
                          ? (isDark ? AppColors.textPrimary : AppColors.lightTextPrimary) 
                          : (isDark ? AppColors.accentBlue : AppColors.accentBlueDark),
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 16.w),
          // Birim Seçim Kutusu (Dropdown)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 2.h),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                dropdownColor: isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurface,
                value: selectedUnit,
                items: units.map((u) {
                  return DropdownMenuItem<String>(
                    value: u,
                    child: Text(
                      u,
                      style: TextStyle(
                        fontFamily: 'JetBrains Mono', 
                        color: isDark ? AppColors.textPrimary : AppColors.lightTextPrimary, 
                        fontSize: 14.sp
                      ),
                    ),
                  );
                }).toList(),
                onChanged: onUnitChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Dönüştürücü Sayısal Klavyesi
  Widget _buildNumericKeypad(BuildContext context, UnitConverterNotifier notifier) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final List<List<String>> keys = [
      ['7', '8', '9', 'DEL'],
      ['4', '5', '6', 'AC'],
      ['1', '2', '3', '±'],
      ['0', '00', '.', '.'], // Nokta genişletilebilir veya sıfır çift geniş yapılabilir
    ];

    return Column(
      children: keys.map((row) {
        return SizedBox(
          height: 38.h,
          child: Row(
            children: row.map((key) {
              if (key == '.' && row.indexOf(key) == 3) return const SizedBox.shrink(); // Çift çizimi engelle

              Color bg = isDark ? AppColors.numberColor : AppColors.lightSurface;
              Color fg = isDark ? AppColors.numberText : AppColors.lightTextPrimary;
              VoidCallback onTap = () => notifier.handleKeyInput(key);
              int flex = 1;

              if (key == 'DEL' || key == 'AC') {
                bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
                fg = key == 'DEL' ? (isDark ? AppColors.functionText : AppColors.lightTextPrimary) : AppColors.errorColor;
              } else if (key == '±' || key == '.') {
                bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
                fg = isDark ? AppColors.functionText : AppColors.lightTextPrimary;
              }

              return CalcButton(
                text: key,
                backgroundColor: bg,
                textColor: fg,
                flex: flex,
                fontSize: 14,
                onTap: onTap,
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }
}
