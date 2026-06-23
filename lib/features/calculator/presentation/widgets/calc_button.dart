import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';

/// Hesap makinesinde kullanılan premium animasyonlu buton bileşeni.
class CalcButton extends StatefulWidget {
  final String text;              // Buton üstündeki yazı
  final IconData? icon;           // Buton üstündeki ikon (varsa yazı yerine gösterilir)
  final Color backgroundColor;    // Arka plan rengi
  final Color textColor;          // Yazı/İkon rengi
  final VoidCallback onTap;       // Tıklama olayı tetikleyicisi
  final double fontSize;          // Yazı boyutu
  final int flex;                 // Genişlik oranı (grid yerleşimleri için)

  const CalcButton({
    super.key,
    required this.text,
    this.icon,
    required this.backgroundColor,
    required this.textColor,
    required this.onTap,
    this.fontSize = 20,
    this.flex = 1,
  });

  @override
  State<CalcButton> createState() => _CalcButtonState();
}

class _CalcButtonState extends State<CalcButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    // Dokunma basma hissi için 0.95x sıkıştırma animasyonu kurulumu
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 50),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    _controller.forward();
    // Haptic feedback (hafif titreşim)
    HapticFeedback.lightImpact();
  }

  void _handleTapUp(TapUpDetails details) {
    _controller.reverse();
    widget.onTap();
  }

  void _handleTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: widget.flex,
      child: Padding(
        padding: EdgeInsets.all(6.r), // Responsive boşluk
        child: GestureDetector(
          onTapDown: _handleTapDown,
          onTapUp: _handleTapUp,
          onTapCancel: _handleTapCancel,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Semantics(
              label: widget.text,
              button: true,
              child: Container(
                height: double.infinity, // Yüksekliği dinamik olarak üst widget'tan alır
                decoration: BoxDecoration(
                  color: widget.backgroundColor,
                  borderRadius: BorderRadius.circular(16.r), // Premium yuvarlak köşeler
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 4.r,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Center(
                  child: widget.icon != null
                      ? Icon(
                          widget.icon,
                          color: widget.textColor,
                          size: 24.r,
                        )
                      : Text(
                          widget.text,
                          style: TextStyle(
                            fontFamily: 'JetBrains Mono',
                            color: widget.textColor,
                            fontSize: widget.fontSize.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
