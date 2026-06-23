import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../providers/programmer_provider.dart';
import 'calc_button.dart';

/// Sayı Tabanı / Programcı (Programmer) Modu Arayüzü.
class ProgrammerPanel extends ConsumerWidget {
  const ProgrammerPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(programmerProvider);
    final notifier = ref.read(programmerProvider.notifier);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        // 1. İfade Ekranı (Girilen tırnaklı bitsel ifade)
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                reverse: true,
                child: Text(
                  state.expression.isEmpty ? ' ' : state.expression,
                  style: TextStyle(
                    fontFamily: 'JetBrains Mono', 
                    color: isDark ? AppColors.textSecondary : AppColors.lightTextSecondary, 
                    fontSize: 16.sp
                  ),
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                state.result,
                style: TextStyle(
                  fontFamily: 'JetBrains Mono',
                  color: state.isError 
                      ? AppColors.errorColor 
                      : (isDark ? AppColors.accentBlue : AppColors.accentBlueDark),
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 8.h),

        // 2. Taban Gösterim Satırları (HEX, DEC, OCT, BIN) - Tıklanınca aktif giriş tabanı olur
        _buildBaseRow(context, 'HEX', state.hexVal, state.radix == 16, () => notifier.setRadix(16)),
        _buildBaseRow(context, 'DEC', state.decVal, state.radix == 10, () => notifier.setRadix(10)),
        _buildBaseRow(context, 'OCT', state.octVal, state.radix == 8, () => notifier.setRadix(8)),
        _buildBaseRow(context, 'BIN', state.binVal, state.radix == 2, () => notifier.setRadix(2)),
        SizedBox(height: 8.h),

        // 3. Programcı Sanal Klavyesi (Dinamik Etkinlik/Pasiflik Kontrollü)
        Expanded(
          child: _buildProgrammerKeyboard(context, state, notifier),
        ),
      ],
    );
  }

  /// Taban satırı tasarımı
  Widget _buildBaseRow(BuildContext context, String label, String value, bool isActive, VoidCallback onTap) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
        margin: EdgeInsets.symmetric(vertical: 2.h),
        decoration: BoxDecoration(
          color: isActive 
              ? (isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant) 
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isActive 
                ? (isDark ? AppColors.accentBlue : AppColors.accentBlueDark).withOpacity(0.3) 
                : Colors.transparent,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 48.w,
              child: Text(
                label,
                style: TextStyle(
                  fontFamily: 'Outfit',
                  color: isActive 
                      ? (isDark ? AppColors.accentBlue : AppColors.accentBlueDark) 
                      : (isDark ? AppColors.textSecondary : AppColors.lightTextSecondary),
                  fontWeight: FontWeight.bold,
                  fontSize: 13.sp,
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                reverse: true,
                child: Text(
                  value,
                  style: TextStyle(
                    fontFamily: 'JetBrains Mono',
                    color: isActive 
                        ? (isDark ? AppColors.textPrimary : AppColors.lightTextPrimary) 
                        : (isDark ? AppColors.textSecondary : AppColors.lightTextSecondary),
                    fontSize: 14.sp,
                    fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Bitsel ve Aritmetik Tuş Takımı
  Widget _buildProgrammerKeyboard(BuildContext context, ProgrammerState state, ProgrammerNotifier notifier) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    // Programcı mod tuş düzeni (HEX harfleri, rakamlar, bitsel operatörler)
    final List<List<String>> rows = [
      ['A', 'B', 'AND', 'OR', 'XOR', 'NOT'],
      ['C', 'D', '7', '8', '9', '<<'],
      ['E', 'F', '4', '5', '6', '>>'],
      ['(', ')', '1', '2', '3', '÷'],
      ['AC', 'DEL', '0', '+', '-', '×'],
    ];

    return Column(
      children: rows.map((row) {
        return Expanded(
          child: Row(
            children: row.map((key) {
              final isEnabled = _isKeyEnabled(key, state.radix);
              
              Color bg = isDark ? AppColors.numberColor : AppColors.lightSurface;
              Color fg = isDark ? AppColors.numberText : AppColors.lightTextPrimary;
              VoidCallback onTap = () => notifier.append(key);

              if (RegExp(r'^[A-F]$').hasMatch(key)) {
                bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
                fg = isDark ? AppColors.functionText : AppColors.lightTextPrimary;
              } else if (key == 'AND' || key == 'OR' || key == 'XOR' || key == 'NOT' || key == '<<' || key == '>>') {
                bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
                fg = isDark ? AppColors.accentBlue : AppColors.accentBlueDark;
                // Motor sembolleri ile eşle
                if (key == 'AND') onTap = () => notifier.append('&');
                if (key == 'OR') onTap = () => notifier.append('|');
                if (key == 'XOR') onTap = () => notifier.append('^');
                if (key == 'NOT') onTap = () => notifier.append('~');
              } else if (key == '÷' || key == '×' || key == '-' || key == '+') {
                bg = AppColors.operatorColor;
                fg = isDark ? AppColors.operatorText : Colors.white;
                if (key == '÷') onTap = () => notifier.append('/');
                if (key == '×') onTap = () => notifier.append('*');
              } else if (key == 'AC') {
                bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
                fg = AppColors.errorColor;
                onTap = notifier.clearAll;
              } else if (key == 'DEL') {
                bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
                fg = isDark ? AppColors.functionText : AppColors.lightTextPrimary;
                onTap = notifier.deleteLast;
              } else if (key == '(' || key == ')') {
                bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
                fg = isDark ? AppColors.functionText : AppColors.lightTextPrimary;
              }

              return CalcButton(
                text: key,
                backgroundColor: isEnabled ? bg : bg.withOpacity(0.15),
                textColor: isEnabled ? fg : fg.withOpacity(0.15),
                fontSize: (key.length > 2) ? 12 : 14,
                onTap: isEnabled ? onTap : () {}, // Pasifse tıklamayı engelle
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }

  /// Hangi tuşların hangi tabanda aktif olacağını belirler
  bool _isKeyEnabled(String key, int radix) {
    // Parantez, AC, DEL ve tüm operatörler her zaman aktiftir
    final alwaysEnabled = [
      'AC', 'DEL', '(', ')', '+', '-', '×', '÷', 'AND', 'OR', 'XOR', 'NOT', '<<', '>>'
    ];
    if (alwaysEnabled.contains(key)) return true;

    // HEX (radix 16) modunda tüm tuşlar aktiftir
    if (radix == 16) return true;

    // Rakam ve harf kontrolü
    if (RegExp(r'^[A-F]$').hasMatch(key)) return false; // Sadece HEX modunda harfler aktiftir

    final intVal = int.tryParse(key);
    if (intVal != null) {
      if (radix == 10) return intVal >= 0 && intVal <= 9;
      if (radix == 8) return intVal >= 0 && intVal <= 7;
      if (radix == 2) return intVal >= 0 && intVal <= 1;
    }
    return false;
  }
}
