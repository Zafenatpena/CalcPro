import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/constants/app_colors.dart';
import '../providers/statistics_provider.dart';
import 'calc_button.dart';

/// İstatistik Modülü Giriş, Sonuç ve Grafik Arayüzü.
class StatisticsPanel extends ConsumerWidget {
  const StatisticsPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(statisticsProvider);
    final notifier = ref.read(statisticsProvider.notifier);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        // 1. Üst Durum Çubuğu (Veri Giriş Göstergesi & Temizle)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'GİRİLEN VERİLER (${state.data.length})',
              style: TextStyle(
                fontFamily: 'Outfit',
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: isDark ? AppColors.textPrimary : AppColors.lightTextPrimary,
              ),
            ),
            if (state.data.isNotEmpty)
              TextButton.icon(
                icon: const Icon(Icons.refresh, color: AppColors.errorColor),
                label: const Text('Temizle', style: TextStyle(color: AppColors.errorColor, fontFamily: 'Outfit')),
                onPressed: notifier.clearAll,
              ),
          ],
        ),
        SizedBox(height: 8.h),

        // 2. Girilen Değerler Yatay Listesi (Çipler halinde)
        Container(
          height: 40.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : AppColors.lightSurfaceVariant,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: state.data.isEmpty
              ? Center(
                  child: Text(
                    'Veri eklemek için aşağıdaki klavyeyi kullanın',
                    style: TextStyle(
                      fontFamily: 'Outfit', 
                      color: isDark ? AppColors.textSecondary : AppColors.lightTextSecondary, 
                      fontSize: 12.sp
                    ),
                  ),
                )
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  itemCount: state.data.length,
                  itemBuilder: (context, index) {
                    final val = state.data[index];
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: InputChip(
                        label: Text(
                          val % 1 == 0 ? val.toInt().toString() : val.toString(),
                          style: TextStyle(
                            fontFamily: 'JetBrains Mono', 
                            color: isDark ? AppColors.textPrimary : AppColors.lightTextPrimary
                          ),
                        ),
                        backgroundColor: isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurface,
                        onDeleted: () => notifier.removeValue(index),
                        deleteIconColor: AppColors.errorColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                      ),
                    );
                  },
                ),
        ),
        SizedBox(height: 12.h),

        // 3. Sonuçlar ve Grafik Bölümü (Kaydırılabilir)
        Expanded(
          flex: 6,
          child: SingleChildScrollView(
            child: Column(
              children: [
                // İstatistik Tablosu (2 Sütunlu Izgara)
                if (state.data.isNotEmpty) ...[
                  _buildResultsGrid(context, state),
                  SizedBox(height: 16.h),
                  // Veri Serisi Grafiği
                  _buildChartSection(context, state),
                ] else
                  SizedBox(
                    height: 150.h,
                    child: Center(
                      child: Icon(
                        Icons.analytics_outlined,
                        size: 64.r,
                        color: (isDark ? AppColors.textSecondary : AppColors.lightTextSecondary).withOpacity(0.3),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),

        // 4. Sanal Klavye Giriş Paneli (Tamsayı/Ondalık/Ekle tuşuyla)
        _buildBufferPanel(context, state),
        SizedBox(height: 8.h),
        _buildNumericKeypad(context, notifier),
      ],
    );
  }

  /// Hesaplama Sonuç Tablosu
  Widget _buildResultsGrid(BuildContext context, StatisticsState state) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    // Gösterilecek istatistik parametreleri
    final items = [
      {'label': 'Ortalama (Mean)', 'val': state.mean},
      {'label': 'Medyan (Median)', 'val': state.median},
      {'label': 'Mod (Mode)', 'val': state.modes.isEmpty ? 'Yok' : state.modes.join(', ')},
      {'label': 'Std. Sapma (s)', 'val': state.sampleStdDev},
      {'label': 'Popülasyon Sapma (σ)', 'val': state.populationStdDev},
      {'label': 'Min / Max', 'val': '${state.min} / ${state.max}'},
      {'label': 'Genişlik (Range)', 'val': state.range},
      {'label': 'Toplam (Σx)', 'val': state.sum},
      {'label': 'Kareler Top. (Σx²)', 'val': state.sumSq},
    ];

    return Table(
      border: TableBorder.all(
        color: isDark ? AppColors.textSecondary.withOpacity(0.1) : AppColors.lightTextSecondary.withOpacity(0.1), 
        width: 1
      ),
      children: items.map((item) {
        final val = item['val'];
        String valStr = '';
        if (val is double) {
          valStr = val % 1 == 0 ? val.toInt().toString() : val.toStringAsFixed(4);
        } else {
          valStr = val.toString();
        }

        return TableRow(
          decoration: BoxDecoration(color: isDark ? AppColors.darkSurface : AppColors.lightSurface),
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              child: Text(
                item['label'] as String,
                style: TextStyle(
                  fontFamily: 'Outfit', 
                  color: isDark ? AppColors.textSecondary : AppColors.lightTextSecondary, 
                  fontSize: 13.sp
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              child: Text(
                valStr,
                style: TextStyle(
                  fontFamily: 'JetBrains Mono', 
                  color: isDark ? AppColors.accentBlue : AppColors.accentBlueDark, 
                  fontSize: 13.sp, 
                  fontWeight: FontWeight.bold
                ),
                textAlign: TextAlign.end,
              ),
            ),
          ],
        );
      }).toList(),
    );
  }

  /// fl_chart Kullanılarak Çizilen Görsel Grafik Bölümü
  Widget _buildChartSection(BuildContext context, StatisticsState state) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      height: 140.h,
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: (isDark ? AppColors.accentBlue : AppColors.accentBlueDark).withOpacity(0.1)
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'VERİ DAĞILIM GRAFİĞİ',
            style: TextStyle(
              fontFamily: 'Outfit', 
              color: isDark ? AppColors.textSecondary : AppColors.lightTextSecondary, 
              fontSize: 11.sp, 
              fontWeight: FontWeight.bold
            ),
          ),
          SizedBox(height: 12.h),
          Expanded(
            child: BarChart(
              BarChartData(
                barGroups: state.data.asMap().entries.map((entry) {
                  return BarChartGroupData(
                    x: entry.key,
                    barRods: [
                      BarChartRodData(
                        toY: entry.value,
                        color: isDark ? AppColors.accentBlue : AppColors.accentBlueDark,
                        width: 8.w,
                        borderRadius: BorderRadius.circular(4.r),
                        backDrawRodData: BackgroundBarChartRodData(
                          show: true,
                          toY: state.max * 1.1,
                          color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
                        ),
                      ),
                    ],
                  );
                }).toList(),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                gridData: const FlGridData(show: false),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Kullanıcının Sayı Giriş Ara Ekranı (Buffer)
  Widget _buildBufferPanel(BuildContext context, StatisticsState state) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'YENİ DEĞER:',
            style: TextStyle(
              fontFamily: 'Outfit', 
              color: isDark ? AppColors.textSecondary : AppColors.lightTextSecondary, 
              fontSize: 13.sp
            ),
          ),
          Text(
            state.inputBuffer.isEmpty ? '0' : state.inputBuffer,
            style: TextStyle(
              fontFamily: 'JetBrains Mono',
              color: isDark ? AppColors.accentBlue : AppColors.accentBlueDark,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  /// İstatistik Sanal Sayı Klavyesi (AC, DEL, ±, ., 0-9 ve EKLE)
  Widget _buildNumericKeypad(BuildContext context, StatisticsNotifier notifier) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final List<List<String>> keys = [
      ['7', '8', '9', 'DEL'],
      ['4', '5', '6', 'AC'],
      ['1', '2', '3', '±'],
      ['0', '.', 'EKLE', 'EKLE'], // EKLE tuşunu 2 birim genişlikte çizeceğiz
    ];

    return Column(
      children: keys.map((row) {
        return SizedBox(
          height: 38.h,
          child: Row(
            children: row.asMap().entries.map((entry) {
              final idx = entry.key;
              final key = entry.value;

              if (key == 'EKLE' && idx == 2) {
                // Soldaki EKLE tuşu kaldırıldı, sağdaki flex: 2 olarak çizilecek.
                return const SizedBox.shrink();
              }

              Color bg = isDark ? AppColors.numberColor : AppColors.lightSurface;
              Color fg = isDark ? AppColors.numberText : AppColors.lightTextPrimary;
              VoidCallback onTap = () => notifier.handleKeyInput(key);
              int flex = 1;

              if (key == 'DEL' || key == 'AC') {
                bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
                fg = key == 'DEL' 
                    ? (isDark ? AppColors.functionText : AppColors.lightTextPrimary) 
                    : AppColors.errorColor;
              } else if (key == '±' || key == '.') {
                bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
                fg = isDark ? AppColors.functionText : AppColors.lightTextPrimary;
              } else if (key == 'EKLE') {
                bg = isDark ? AppColors.accentBlue : AppColors.accentBlueDark;
                fg = isDark ? AppColors.darkBackground : Colors.white;
                flex = 2; // Çift genişlik
                onTap = notifier.addValue;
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
