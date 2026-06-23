import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/engine/scientific_engine.dart';

/// Hesaplama ifadesini ve sonucunu gösteren premium ekran paneli.
class DisplayPanel extends StatelessWidget {
  final String expression;
  final String result;
  final AngleMode angleMode;
  final String activeMode;
  final bool isError;

  const DisplayPanel({
    super.key,
    required this.expression,
    required this.result,
    required this.angleMode,
    required this.activeMode,
    required this.isError,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    // Açı birimi metnini belirle
    String angleStr = '';
    switch (angleMode) {
      case AngleMode.degree:
        angleStr = 'DEG';
        break;
      case AngleMode.radian:
        angleStr = 'RAD';
        break;
      case AngleMode.gradian:
        angleStr = 'GRAD';
        break;
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10.r,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Üst Durum Çubuğu (Açı modu ve aktif mod göstergesi)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Mod Göstergesi
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkBackground : AppColors.lightBackground,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: (isDark ? AppColors.accentBlue : AppColors.accentBlueDark).withOpacity(0.3)),
                ),
                child: Text(
                  activeMode.toUpperCase(),
                  style: TextStyle(
                    fontFamily: 'Outfit',
                    color: isDark ? AppColors.accentBlue : AppColors.accentBlueDark,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              // Açı Modu Göstergesi
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkBackground : AppColors.lightBackground,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: AppColors.operatorColor.withOpacity(0.3)),
                ),
                child: Text(
                  angleStr,
                  style: TextStyle(
                    fontFamily: 'Outfit',
                    color: AppColors.operatorColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          // Giriş İfadesi (Yatay kaydırma destekli)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            child: Text(
              expression.isEmpty ? ' ' : expression,
              style: TextStyle(
                fontFamily: 'JetBrains Mono',
                color: isDark ? AppColors.textSecondary : AppColors.lightTextSecondary,
                fontSize: 22.sp,
              ),
            ),
          ),
          SizedBox(height: 12.h),
          // Hesaplama Sonucu (Hata durumunda kırmızı renkli gösterim)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            child: Text(
              result,
              style: TextStyle(
                fontFamily: 'Outfit',
                color: isError 
                    ? AppColors.errorColor 
                    : (isDark ? AppColors.textPrimary : AppColors.lightTextPrimary),
                fontSize: result.length > 10 ? 36.sp : 48.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
