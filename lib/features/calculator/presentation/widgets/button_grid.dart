import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../providers/calculator_provider.dart';
import 'calc_button.dart';

/// Farklı modlara (STD, SCI) göre ilgili sanal tuş takımını çizen ızgara widget'ı.
class ButtonGrid extends ConsumerStatefulWidget {
  final String activeMode;

  const ButtonGrid({
    super.key,
    required this.activeMode,
  });

  @override
  ConsumerState<ButtonGrid> createState() => _ButtonGridState();
}

class _ButtonGridState extends ConsumerState<ButtonGrid> {
  bool _isInverse = false; // Trigonometrik ters işlemleri (sin -> asin) aktifleştirme durumu

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(calculatorProvider.notifier);

    if (widget.activeMode == 'scientific') {
      return _buildScientificGrid(notifier);
    } else {
      return _buildStandardGrid(notifier);
    }
  }

  /// Standart Hesap Makinesi Buton Izgarası (STD)
  Widget _buildStandardGrid(CalculatorNotifier notifier) {
    // Standart mod tuşlarının listesi
    final List<List<String>> stdKeys = [
      ['AC', '(', ')', '÷'],
      ['7', '8', '9', '×'],
      ['4', '5', '6', '-'],
      ['1', '2', '3', '+'],
      ['±', '0', '.', '='],
    ];

    return Column(
      children: stdKeys.map((row) {
        return Expanded(
          child: Row(
            children: row.map((key) {
              return _buildStandardButton(key, notifier);
            }).toList(),
          ),
        );
      }).toList(),
    );
  }

  /// Bilimsel Hesap Makinesi Buton Izgarası (SCI)
  Widget _buildScientificGrid(CalculatorNotifier notifier) {
    // Bilimsel mod tuşlarının listesi (Hafıza çubuğu hariç 6 satır)
    final List<List<String>> sciKeys = [
      ['INV', 'sin', 'cos', 'tan', 'π', 'e'],
      ['xʸ', 'ln', 'log', '√', 'nCr', 'nPr'],
      ['7', '8', '9', '(', ')', '÷'],
      ['4', '5', '6', 'x²', 'x³', '×'],
      ['1', '2', '3', 'mod', 'n!', '-'],
      ['0', '.', '±', 'AC', 'DEL', '='],
    ];

    return Column(
      children: [
        // Hafıza İşlem Çubuğu (MC, MR, M+, M-, MS)
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildMemoryTextButton('MC', () => notifier.memoryClear(0)),
              _buildMemoryTextButton('MR', () => notifier.memoryRecall(0)),
              _buildMemoryTextButton('M+', () => notifier.memoryAdd(0)),
              _buildMemoryTextButton('M-', () => notifier.memorySubtract(0)),
              _buildMemoryTextButton('MS', () => notifier.memoryStore(0)),
            ],
          ),
        ),
        SizedBox(height: 2.h),
        // Buton Satırları
        ...sciKeys.map((row) {
          return Expanded(
            child: Row(
              children: row.map((key) {
                return _buildScientificButton(key, notifier);
              }).toList(),
            ),
          );
        }),
      ],
    );
  }

  /// Standart mod için buton oluşturucu
  Widget _buildStandardButton(String key, CalculatorNotifier notifier) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    Color bg = isDark ? AppColors.numberColor : AppColors.lightSurface;
    Color fg = isDark ? AppColors.numberText : AppColors.lightTextPrimary;
    VoidCallback onTap = () => notifier.append(key);

    if (key == 'AC') {
      bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
      fg = AppColors.errorColor;
      onTap = notifier.clearAll;
    } else if (key == '(' || key == ')') {
      bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
      fg = isDark ? AppColors.functionText : AppColors.lightTextPrimary;
    } else if (key == '÷' || key == '×' || key == '-' || key == '+') {
      bg = AppColors.operatorColor;
      fg = isDark ? AppColors.operatorText : Colors.white;
      onTap = () => notifier.append(key);
    } else if (key == '=') {
      bg = isDark ? AppColors.accentBlue : AppColors.accentBlueDark;
      fg = isDark ? AppColors.darkBackground : Colors.white;
      onTap = notifier.evaluate;
    } else if (key == '±') {
      onTap = () => notifier.append('-');
    }

    return CalcButton(
      text: key,
      backgroundColor: bg,
      textColor: fg,
      onTap: onTap,
    );
  }

  /// Bilimsel mod için buton oluşturucu
  Widget _buildScientificButton(String key, CalculatorNotifier notifier) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    Color bg = isDark ? AppColors.numberColor : AppColors.lightSurface;
    Color fg = isDark ? AppColors.numberText : AppColors.lightTextPrimary;
    VoidCallback onTap = () => notifier.append(key);
    IconData? icon;
    double fontSize = 15;

    // Özel etiket ve fonksiyon dönüşümleri
    String displayLabel = key;

    if (key == 'INV') {
      bg = _isInverse 
          ? (isDark ? AppColors.accentBlue : AppColors.accentBlueDark) 
          : (isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant);
      fg = _isInverse 
          ? (isDark ? AppColors.darkBackground : Colors.white) 
          : (isDark ? AppColors.accentBlue : AppColors.accentBlueDark);
      onTap = () {
        setState(() {
          _isInverse = !_isInverse;
        });
      };
    } else if (key == 'sin' || key == 'cos' || key == 'tan') {
      bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
      fg = isDark ? AppColors.functionText : AppColors.lightTextPrimary;
      displayLabel = _isInverse ? '${key}⁻¹' : key;
      final appendVal = _isInverse
          ? (key == 'sin'
              ? 'asin'
              : (key == 'cos' ? 'acos' : 'atan'))
          : key;
      onTap = () => notifier.append(appendVal);
    } else if (key == 'π' || key == 'e') {
      bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
      fg = isDark ? AppColors.accentBlue : AppColors.accentBlueDark;
    } else if (key == 'xʸ' || key == 'ln' || key == 'log' || key == '√' || key == 'nCr' || key == 'nPr') {
      bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
      fg = isDark ? AppColors.functionText : AppColors.lightTextPrimary;
      fontSize = 14;
      if (key == 'xʸ') onTap = () => notifier.append('^');
      if (key == '√') onTap = () => notifier.append('sqrt');
    } else if (key == 'x²') {
      bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
      fg = isDark ? AppColors.functionText : AppColors.lightTextPrimary;
      fontSize = 14;
      onTap = () => notifier.append('^2');
    } else if (key == 'x³') {
      bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
      fg = isDark ? AppColors.functionText : AppColors.lightTextPrimary;
      fontSize = 14;
      onTap = () => notifier.append('^3');
    } else if (key == 'mod') {
      bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
      fg = isDark ? AppColors.functionText : AppColors.lightTextPrimary;
      fontSize = 14;
      onTap = () => notifier.append('%');
    } else if (key == 'n!') {
      bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
      fg = isDark ? AppColors.functionText : AppColors.lightTextPrimary;
      fontSize = 14;
      displayLabel = 'x!';
      onTap = () => notifier.append('!');
    } else if (key == 'AC') {
      bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
      fg = AppColors.errorColor;
      onTap = notifier.clearAll;
    } else if (key == 'DEL') {
      bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
      fg = isDark ? AppColors.functionText : AppColors.lightTextPrimary;
      icon = Icons.backspace_outlined;
      onTap = notifier.deleteLast;
    } else if (key == '÷' || key == '×' || key == '-' || key == '+') {
      bg = AppColors.operatorColor;
      fg = isDark ? AppColors.operatorText : Colors.white;
      onTap = () => notifier.append(key);
    } else if (key == '=') {
      bg = isDark ? AppColors.accentBlue : AppColors.accentBlueDark;
      fg = isDark ? AppColors.darkBackground : Colors.white;
      onTap = notifier.evaluate;
    } else if (key == '(' || key == ')') {
      bg = isDark ? AppColors.functionColor : AppColors.lightSurfaceVariant;
      fg = isDark ? AppColors.functionText : AppColors.lightTextPrimary;
    } else if (key == '±') {
      onTap = () => notifier.append('-');
    }

    return CalcButton(
      text: displayLabel,
      icon: icon,
      backgroundColor: bg,
      textColor: fg,
      fontSize: fontSize,
      onTap: onTap,
    );
  }

  /// Hafıza tuşlarının tasarımı için yardımcı fonksiyon
  Widget _buildMemoryTextButton(String text, VoidCallback onTap) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
        child: Text(
          text,
          style: TextStyle(
            fontFamily: 'JetBrains Mono',
            color: isDark ? AppColors.textSecondary : AppColors.lightTextSecondary,
            fontSize: 13.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
