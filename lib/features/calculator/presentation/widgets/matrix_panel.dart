import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../providers/matrix_provider.dart';
import 'calc_button.dart';

/// Matris Giriş, Çıkış ve Özel Klavye Arayüzü.
class MatrixPanel extends ConsumerWidget {
  const MatrixPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(matrixProvider);
    final notifier = ref.read(matrixProvider.notifier);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        // 1. Üst Kontrol Çubuğu (Boyut Seçimi & Temizleme)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                _buildDimensionChip(context, 2, state, notifier),
                SizedBox(width: 6.w),
                _buildDimensionChip(context, 3, state, notifier),
                SizedBox(width: 6.w),
                _buildDimensionChip(context, 4, state, notifier),
                SizedBox(width: 6.w),
                _buildDimensionChip(context, 5, state, notifier),
              ],
            ),
            TextButton.icon(
              icon: const Icon(Icons.refresh, color: AppColors.errorColor),
              label: const Text('Temizle', style: TextStyle(color: AppColors.errorColor, fontFamily: 'Outfit')),
              onPressed: notifier.clearMatrices,
            ),
          ],
        ),
        SizedBox(height: 8.h),

        // 2. Matris Gösterim ve Hücre Seçim Bölümü
        Expanded(
          flex: 6,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Matris A
                    Expanded(
                      child: Column(
                        children: [
                          Text('MATRİS A', style: _titleStyle(context)),
                          SizedBox(height: 8.h),
                          _buildMatrixGrid(context, 'A', state.matrixA, state, notifier),
                        ],
                      ),
                    ),
                    SizedBox(width: 12.w),
                    // Matris B
                    Expanded(
                      child: Column(
                        children: [
                          Text('MATRİS B', style: _titleStyle(context)),
                          SizedBox(height: 8.h),
                          _buildMatrixGrid(context, 'B', state.matrixB, state, notifier),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),

                // 3. Matris İşlem Butonları (A+B, A-B, AxB, Det, Transpoz)
                _buildMatrixOperations(context, notifier),
                SizedBox(height: 16.h),

                // 4. Sonuç Bölümü
                _buildResultSection(context, state),
              ],
            ),
          ),
        ),

        // 5. Özel Sanal Tuş Takımı (Hücre Girişleri İçin)
        Container(
          padding: EdgeInsets.only(top: 8.h),
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: (isDark ? AppColors.textSecondary : AppColors.lightTextSecondary).withOpacity(0.1))),
          ),
          child: _buildNumericKeypad(context, notifier),
        ),
      ],
    );
  }

  TextStyle _titleStyle(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextStyle(
      fontFamily: 'Outfit',
      color: isDark ? AppColors.textPrimary : AppColors.lightTextPrimary,
      fontSize: 14.sp,
      fontWeight: FontWeight.bold,
    );
  }

  /// Matris boyutunu seçmek için Chip widget'ı
  Widget _buildDimensionChip(BuildContext context, int size, MatrixState state, MatrixNotifier notifier) {
    final isSelected = state.size == size;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ChoiceChip(
      label: Text(
        '${size}x$size', 
        style: TextStyle(
          fontFamily: 'Outfit', 
          color: isSelected 
              ? AppColors.darkBackground 
              : (isDark ? AppColors.textSecondary : AppColors.lightTextSecondary),
          fontSize: 11.sp,
          fontWeight: FontWeight.bold
        )
      ),
      selected: isSelected,
      selectedColor: isDark ? AppColors.accentBlue : AppColors.accentBlueDark,
      backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurfaceVariant,
      showCheckmark: false,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      onSelected: (selected) {
        if (selected) notifier.setSize(size);
      },
    );
  }

  /// Matris Hücrelerini Çizen Izgara
  Widget _buildMatrixGrid(BuildContext context, String matrixName, List<List<double>> matrix, MatrixState state, MatrixNotifier notifier) {
    final size = state.size;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Table(
      border: TableBorder.symmetric(
        inside: BorderSide(color: (isDark ? AppColors.textSecondary : AppColors.lightTextSecondary).withOpacity(0.2), width: 1),
      ),
      children: List.generate(size, (r) {
        return TableRow(
          children: List.generate(size, (c) {
            final isFocused = state.activeMatrix == matrixName && state.activeRow == r && state.activeCol == c;
            final val = matrix[r][c];
            
            // Eğer hücre odaklanmışsa arabelleği göster, değilse kaydedilen değeri göster
            final displayVal = isFocused 
                ? (state.cellInputBuffer.isEmpty ? '0' : state.cellInputBuffer)
                : (val % 1 == 0 ? val.toInt().toString() : val.toString());

            double cellHeight;
            double fontSize;
            if (size == 2) {
              cellHeight = 54.h;
              fontSize = 16.sp;
            } else if (size == 3) {
              cellHeight = 38.h;
              fontSize = 13.sp;
            } else if (size == 4) {
              cellHeight = 30.h;
              fontSize = 11.sp;
            } else {
              cellHeight = 26.h;
              fontSize = 10.sp;
            }

            return InkWell(
              onTap: () => notifier.setFocus(matrixName, r, c),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                height: cellHeight,
                margin: EdgeInsets.all(size > 3 ? 2.r : 4.r),
                decoration: BoxDecoration(
                  color: isFocused 
                      ? (isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant)
                      : (isDark ? AppColors.darkSurface : AppColors.lightSurface),
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: isFocused 
                        ? (isDark ? AppColors.accentBlue : AppColors.accentBlueDark) 
                        : (isDark ? AppColors.textSecondary.withOpacity(0.1) : AppColors.lightTextSecondary.withOpacity(0.15)),
                    width: isFocused ? 1.5 : 1,
                  ),
                ),
                child: Center(
                  child: Text(
                    displayVal,
                    style: TextStyle(
                      fontFamily: 'JetBrains Mono',
                      color: isFocused 
                          ? (isDark ? AppColors.accentBlue : AppColors.accentBlueDark) 
                          : (isDark ? AppColors.textPrimary : AppColors.lightTextPrimary),
                      fontSize: fontSize,
                      fontWeight: isFocused ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            );
          }),
        );
      }),
    );
  }

  /// Matris İşlemleri Düğmeleri
  Widget _buildMatrixOperations(BuildContext context, MatrixNotifier notifier) {
    return Column(
      children: [
        Row(
          children: [
            _buildOpButton(context, 'A + B', notifier.addMatrices),
            _buildOpButton(context, 'A - B', notifier.subtractMatrices),
            _buildOpButton(context, 'A × B', notifier.multiplyMatrices),
          ],
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            _buildOpButton(context, 'Det(A)', notifier.determinantA),
            _buildOpButton(context, 'Det(B)', notifier.determinantB),
            _buildOpButton(context, 'Trans(A)', notifier.transposeA),
            _buildOpButton(context, 'Trans(B)', notifier.transposeB),
          ],
        ),
      ],
    );
  }

  Widget _buildOpButton(BuildContext context, String text, VoidCallback onTap) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant,
            foregroundColor: isDark ? AppColors.accentBlue : AppColors.accentBlueDark,
            padding: EdgeInsets.symmetric(vertical: 10.h),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
          ),
          onPressed: onTap,
          child: Text(
            text,
            style: TextStyle(fontFamily: 'Outfit', fontSize: 13.sp, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  /// Matris Sonuç Paneli
  Widget _buildResultSection(BuildContext context, MatrixState state) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (state.errorMessage != null) {
      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: AppColors.errorColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.errorColor.withOpacity(0.3)),
        ),
        child: Text(
          state.errorMessage!,
          style: TextStyle(fontFamily: 'Outfit', color: AppColors.errorColor, fontSize: 14.sp),
          textAlign: TextAlign.center,
        ),
      );
    }

    final scalar = state.resultScalar;
    if (scalar != null) {
      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: (isDark ? AppColors.accentBlue : AppColors.accentBlueDark).withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Text(
              'SONUÇ (DEĞER)', 
              style: TextStyle(
                fontFamily: 'Outfit', 
                color: isDark ? AppColors.textSecondary : AppColors.lightTextSecondary, 
                fontSize: 12.sp
              )
            ),
            SizedBox(height: 4.h),
            Text(
              scalar % 1 == 0 ? scalar.toInt().toString() : scalar.toString(),
              style: TextStyle(
                fontFamily: 'Outfit', 
                color: isDark ? AppColors.accentBlue : AppColors.accentBlueDark, 
                fontSize: 24.sp, 
                fontWeight: FontWeight.bold
              ),
            ),
          ],
        ),
      );
    }

    if (state.resultMatrix != null) {
      final res = state.resultMatrix!;
      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: (isDark ? AppColors.accentBlue : AppColors.accentBlueDark).withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Text(
              'SONUÇ MATRİSİ', 
              style: TextStyle(
                fontFamily: 'Outfit', 
                color: isDark ? AppColors.textSecondary : AppColors.lightTextSecondary, 
                fontSize: 12.sp
              )
            ),
            SizedBox(height: 8.h),
            Column(
              children: res.map((row) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: row.map((val) {
                    final displayVal = val % 1 == 0 ? val.toInt().toString() : val.toStringAsFixed(2);
                    return Container(
                      width: 50.w, // 4x4 ve 5x5 sonuçların sığması için küçültüldü
                      padding: EdgeInsets.symmetric(vertical: 4.h),
                      margin: EdgeInsets.all(2.r),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Text(
                        displayVal,
                        style: TextStyle(
                          fontFamily: 'JetBrains Mono', 
                          color: isDark ? AppColors.textPrimary : AppColors.lightTextPrimary, 
                          fontSize: 11.sp
                        ),
                        textAlign: TextAlign.center,
                      ),
                    );
                  }).toList(),
                );
              }).toList(),
            ),
          ],
        ),
      );
    }

    return const SizedBox.shrink();
  }

  /// Hücrelere Değer Girişi Yapılmasını Sağlayan Sanal Sayı Klavyesi
  Widget _buildNumericKeypad(BuildContext context, MatrixNotifier notifier) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final List<List<String>> keys = [
      ['7', '8', '9', 'DEL'],
      ['4', '5', '6', 'AC'],
      ['1', '2', '3', '±'],
      ['0', '00', '.', 'OK'],
    ];

    return Column(
      children: keys.map((row) {
        return SizedBox(
          height: 38.h,
          child: Row(
            children: row.map((key) {
              Color bg = isDark ? AppColors.numberColor : AppColors.lightSurface;
              Color fg = isDark ? AppColors.numberText : AppColors.lightTextPrimary;
              VoidCallback onTap = () => notifier.handleKeyInput(key);

              if (key == 'DEL' || key == 'AC') {
                bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
                fg = key == 'DEL' ? (isDark ? AppColors.functionText : AppColors.lightTextPrimary) : AppColors.errorColor;
              } else if (key == '±' || key == '.') {
                bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
                fg = isDark ? AppColors.functionText : AppColors.lightTextPrimary;
              } else if (key == 'OK') {
                bg = isDark ? AppColors.accentBlue : AppColors.accentBlueDark;
                fg = isDark ? AppColors.darkBackground : Colors.white;
                onTap = notifier.moveToNextCell;
              }

              return CalcButton(
                text: key,
                backgroundColor: bg,
                textColor: fg,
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
