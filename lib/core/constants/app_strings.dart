/// CalcPro uygulamasındaki tüm metinlerin (hardcoded string) merkezi olarak tutulduğu sınıf.
class AppStrings {
  AppStrings._();

  static const String appName = 'CalcPro';
  
  // Mod İsimleri
  static const String modeStandard = 'Standart';
  static const String modeScientific = 'Bilimsel';
  static const String modeMatrix = 'Matris';
  static const String modeStatistics = 'İstatistik';
  static const String modeProgrammer = 'Programcı';
  static const String modeUnitConverter = 'Birim Dönüştürücü';
  static const String modeConstants = 'Sabitler';

  // Hata Mesajları
  static const String errDivisionByZero = 'Sıfıra bölünemez';
  static const String errDomain = 'Tanım kümesi hatası';
  static const String errOverflow = 'Değer çok büyük (Taşma)';
  static const String errParse = 'Hatalı ifade';
  static const String errFactorialRange = 'Faktöriyel değeri 0-170 arasında olmalıdır';
  static const String errUnknown = 'Bilinmeyen hata';

  // Arayüz Terimleri
  static const String historyTitle = 'Hesaplama Geçmişi';
  static const String clearHistory = 'Geçmişi Temizle';
  static const String historyEmpty = 'Geçmiş henüz boş';
  static const String copyExpression = 'İfadeyi Kopyala';
  static const String copyResult = 'Sonucu Kopyala';
  static const String copied = 'Kopyalandı!';
  static const String close = 'Kapat';
  
  // İstatistik Terimleri
  static const String statMean = 'Ortalama (Mean)';
  static const String statMedian = 'Medyan (Median)';
  static const String statMode = 'Mod (Mode)';
  static const String statStdDev = 'Standart Sapma (σ)';
  static const String statVariance = 'Varyans (s²)';
  static const String statMinMax = 'Min / Max';
  static const String statSum = 'Toplam (Σx)';
  static const String statSumSq = 'Kareli Toplam (Σx²)';
  static const String statEnterData = 'Virgülle ayrılmış veri serisi girin:';
  static const String statCalculate = 'Hesapla';
  static const String statInvalidData = 'Geçersiz veri serisi';
  
  // Matris Terimleri
  static const String matrixDimensions = 'Matris Boyutu';
  static const String matrixDeterminant = 'Determinant';
  static const String matrixTranspose = 'Transpoz';
  static const String matrixInverse = 'Tersi';
  static const String matrixClear = 'Temizle';
  static const String matrixSolve = 'Çöz';
  
  // Birim Dönüştürücü Terimleri
  static const String selectCategory = 'Kategori Seçin';
  static const String fromUnit = 'Kaynak Birim';
  static const String toUnit = 'Hedef Birim';
}
