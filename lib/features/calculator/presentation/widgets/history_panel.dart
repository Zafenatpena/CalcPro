import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../providers/calculator_provider.dart';
import '../../domain/models/calculation_result.dart';

/// Hesap geçmişini gösteren ve kullanıcıya kopyalama/ekrana aktarma seçenekleri sunan alt panel (BottomSheet).
class HistoryPanel extends ConsumerWidget {
  const HistoryPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(calculatorProvider);
    final notifier = ref.read(calculatorProvider.notifier);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: MediaQuery.of(context).size.height * 0.6, // Ekranın %60'ı
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Column(
        children: [
          // Sürgü Göstergesi
          Container(
            width: 40.w,
            height: 4.h,
            margin: EdgeInsets.only(bottom: 16.h),
            decoration: BoxDecoration(
              color: (isDark ? AppColors.textSecondary : AppColors.lightTextSecondary).withOpacity(0.3),
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          // Başlık ve Temizle Düğmesi
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.historyTitle,
                style: TextStyle(
                  fontFamily: 'Outfit',
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: isDark ? AppColors.textPrimary : AppColors.lightTextPrimary,
                ),
              ),
              if (state.history.isNotEmpty)
                TextButton(
                  onPressed: () {
                    notifier.clearHistory();
                  },
                  child: Text(
                    AppStrings.clearHistory,
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      color: AppColors.errorColor,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
            ],
          ),
          Divider(color: (isDark ? AppColors.textSecondary : AppColors.lightTextSecondary).withOpacity(0.2)),
          SizedBox(height: 8.h),
          // Geçmiş Listesi
          Expanded(
            child: state.history.isEmpty
                ? Center(
                    child: Text(
                      AppStrings.historyEmpty,
                      style: TextStyle(
                        fontFamily: 'Outfit',
                        color: isDark ? AppColors.textSecondary : AppColors.lightTextSecondary,
                        fontSize: 16.sp,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: state.history.length,
                    itemBuilder: (context, index) {
                      final item = state.history[index];
                      return _buildHistoryItem(context, item, notifier);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  /// Her bir geçmiş öğesinin tasarımı
  Widget _buildHistoryItem(BuildContext context, CalculationResult item, CalculatorNotifier notifier) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: () => _showHistoryOptionsDialog(context, item, notifier),
      borderRadius: BorderRadius.circular(12.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // İfade
            Text(
              item.expression,
              style: TextStyle(
                fontFamily: 'JetBrains Mono',
                color: isDark ? AppColors.textSecondary : AppColors.lightTextSecondary,
                fontSize: 16.sp,
              ),
            ),
            SizedBox(height: 4.h),
            // Sonuç
            Text(
              item.result,
              style: TextStyle(
                fontFamily: 'Outfit',
                color: isDark ? AppColors.accentBlue : AppColors.accentBlueDark,
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Geçmiş öğesine tıklandığında açılan işlem seçenekleri penceresi (Dialog)
  void _showHistoryOptionsDialog(BuildContext context, CalculationResult item, CalculatorNotifier notifier) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant,
          title: Text(
            'İşlem Seçin',
            style: TextStyle(
              fontFamily: 'Outfit', 
              color: isDark ? AppColors.textPrimary : AppColors.lightTextPrimary, 
              fontSize: 18.sp
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDialogOption(
                context,
                icon: Icons.copy,
                text: 'İfadeyi Kopyala',
                onTap: () {
                  Clipboard.setData(ClipboardData(text: item.expression));
                  Navigator.pop(context);
                  _showToast(context, 'İfade kopyalandı.');
                },
              ),
              _buildDialogOption(
                context,
                icon: Icons.assignment_turned_in,
                text: 'Sonucu Kopyala',
                onTap: () {
                  Clipboard.setData(ClipboardData(text: item.result));
                  Navigator.pop(context);
                  _showToast(context, 'Sonuç kopyalandı.');
                },
              ),
              _buildDialogOption(
                context,
                icon: Icons.input,
                text: 'Ekrana Aktar',
                onTap: () {
                  notifier.clearAll();
                  notifier.append(item.expression);
                  Navigator.pop(context);
                  Navigator.pop(context); // Bottom sheet'i de kapat
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                AppStrings.close,
                style: TextStyle(
                  fontFamily: 'Outfit', 
                  color: isDark ? AppColors.textSecondary : AppColors.lightTextSecondary
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  /// Seçenek satırı tasarımı
  Widget _buildDialogOption(BuildContext context, {required IconData icon, required String text, required VoidCallback onTap}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      leading: Icon(icon, color: isDark ? AppColors.accentBlue : AppColors.accentBlueDark),
      title: Text(
        text,
        style: TextStyle(
          fontFamily: 'Outfit', 
          color: isDark ? AppColors.textPrimary : AppColors.lightTextPrimary, 
          fontSize: 15.sp
        ),
      ),
      onTap: onTap,
    );
  }

  /// Kopyalama bildirimi gösterir
  void _showToast(BuildContext context, String message) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(fontFamily: 'Outfit', color: isDark ? Colors.white : AppColors.lightTextPrimary),
        ),
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurfaceVariant,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
