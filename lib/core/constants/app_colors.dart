import 'package:flutter/material.dart';

/// CalcPro uygulamasında kullanılan tüm renklerin tanımlandığı sınıf.
class AppColors {
  AppColors._();

  // Koyu Tema Renkleri
  static const Color darkBackground = Color(0xFF0F0F1A); // Premium koyu arka plan
  static const Color darkSurface = Color(0xFF181824);    // Panel ve kart yüzeyleri
  static const Color darkSurfaceVariant = Color(0xFF232334); // Giriş alanları veya aktif panel
  
  // Vurgu (Accent) Renkleri (Elektrik Mavisi / Neon Turkuaz)
  static const Color accentBlue = Color(0xFF00E5FF);     // Neon Turkuaz/Mavi
  static const Color accentBlueDark = Color(0xFF00BFFF); // Elektrik Mavisi
  
  // Operatör Butonları (Amber/Turuncu Tonları)
  static const Color operatorColor = Color(0xFFFFA726);  // Turuncu/Amber
  static const Color operatorText = Color(0xFF0F0F1A);   // Operatör üzerindeki koyu metin
  
  // Fonksiyon Butonları (Slate/Koyu Gri)
  static const Color functionColor = Color(0xFF2D3243);  // Koyu slate
  static const Color functionText = Color(0xFFE0E0E0);   // Fonksiyon metin rengi
  
  // Sayı Butonları (Orta Koyu Gri)
  static const Color numberColor = Color(0xFF1E2235);    // Orta koyu gri/slate
  static const Color numberText = Color(0xFFFFFFFF);     // Beyaz sayı rengi
  
  // Temel Metin Renkleri
  static const Color textPrimary = Color(0xFFFFFFFF);    // Ana beyaz metin
  static const Color textSecondary = Color(0xFF8E92A4);  // İkincil gri metin (ifade ekranı için)
  
  // Hata Rengi
  static const Color errorColor = Color(0xFFFF5252);     // Hata durumları için kırmızı renk

  // Light Tema Renkleri (Gerektiğinde geçiş yapmak için)
  static const Color lightBackground = Color(0xFFF5F7FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFE8ECEF);
  static const Color lightTextPrimary = Color(0xFF1E2235);
  static const Color lightTextSecondary = Color(0xFF6B7280);
}
