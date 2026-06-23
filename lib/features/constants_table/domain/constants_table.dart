/// Fiziksel, kimyasal veya matematiksel sabitlerin model sınıfı.
class PhysicalConstant {
  final String symbol;      // Sabit sembolü (örn: "c", "G")
  final String name;        // Sabitin adı (örn: "Işık Hızı", "Yerçekimi İvmesi")
  final String value;       // Sabitin değeri (Double string olarak, örn: "299792458")
  final String unit;        // Sabitin birimi (örn: "m/s", "m³/kg·s²")
  final String category;    // Kategorisi (örn: "Fizik", "Kimya", "Matematik")

  const PhysicalConstant({
    required this.symbol,
    required this.name,
    required this.value,
    required this.unit,
    required this.category,
  });
}

/// Tüm 50+ sabitin tutulduğu veri tablosu sınıfı.
class ConstantsTable {
  ConstantsTable._();

  static const List<PhysicalConstant> constants = [
    // --- Matematik ---
    PhysicalConstant(symbol: 'π', name: 'Pi Sayısı', value: '3.141592653589793', unit: '-', category: 'Matematik'),
    PhysicalConstant(symbol: 'e', name: 'Euler Sayısı', value: '2.718281828459045', unit: '-', category: 'Matematik'),
    PhysicalConstant(symbol: 'phi', name: 'Altın Oran (φ)', value: '1.618033988749895', unit: '-', category: 'Matematik'),
    PhysicalConstant(symbol: '√2', name: 'Pisagor Sabiti', value: '1.414213562373095', unit: '-', category: 'Matematik'),

    // --- Fizik ---
    PhysicalConstant(symbol: 'c', name: 'Işık Hızı (Vakumda)', value: '299792458', unit: 'm/s', category: 'Fizik'),
    PhysicalConstant(symbol: 'g', name: 'Yerçekimi İvmesi (Standart)', value: '9.80665', unit: 'm/s²', category: 'Fizik'),
    PhysicalConstant(symbol: 'G', name: 'Newton Kütleçekim Sabiti', value: '6.6743e-11', unit: 'm³/kg·s²', category: 'Fizik'),
    PhysicalConstant(symbol: 'h', name: 'Planck Sabiti', value: '6.62607015e-34', unit: 'J·s', category: 'Fizik'),
    PhysicalConstant(symbol: 'hbar', name: 'İndirgenmiş Planck Sabiti', value: '1.054571817e-34', unit: 'J·s', category: 'Fizik'),
    PhysicalConstant(symbol: 'k_B', name: 'Boltzmann Sabiti', value: '1.380649e-23', unit: 'J/K', category: 'Fizik'),
    PhysicalConstant(symbol: 'e_charge', name: 'Elementer Yük', value: '1.602176634e-19', unit: 'C', category: 'Fizik'),
    PhysicalConstant(symbol: 'm_e', name: 'Elektronun Kütlesi', value: '9.1093837015e-31', unit: 'kg', category: 'Fizik'),
    PhysicalConstant(symbol: 'm_p', name: 'Protonun Kütlesi', value: '1.67262192369e-27', unit: 'kg', category: 'Fizik'),
    PhysicalConstant(symbol: 'm_n', name: 'Nötronun Kütlesi', value: '1.67492749804e-27', unit: 'kg', category: 'Fizik'),
    PhysicalConstant(symbol: 'ε_0', name: 'Elektriksel Geçirgenlik (Boşluk)', value: '8.8541878128e-12', unit: 'F/m', category: 'Fizik'),
    PhysicalConstant(symbol: 'μ_0', name: 'Manyetik Geçirgenlik (Boşluk)', value: '1.25663706212e-6', unit: 'N/A²', category: 'Fizik'),
    PhysicalConstant(symbol: 'R_inf', name: 'Rydberg Sabiti', value: '10973731.56816', unit: '1/m', category: 'Fizik'),
    PhysicalConstant(symbol: 'α', name: 'İnce Yapı Sabiti', value: '0.0072973525693', unit: '-', category: 'Fizik'),
    PhysicalConstant(symbol: 'a_0', name: 'Bohr Yarıçapı', value: '5.291772109e-11', unit: 'm', category: 'Fizik'),
    PhysicalConstant(symbol: 'μ_B', name: 'Bohr Manyetonu', value: '9.2740100783e-24', unit: 'J/T', category: 'Fizik'),
    PhysicalConstant(symbol: 'μ_N', name: 'Nükleer Manyeton', value: '5.0507837461e-27', unit: 'J/T', category: 'Fizik'),
    PhysicalConstant(symbol: 'r_e', name: 'Klasik Elektron Yarıçapı', value: '2.8179403262e-15', unit: 'm', category: 'Fizik'),
    PhysicalConstant(symbol: 'σ_e', name: 'Thomson Kesit Alanı', value: '6.6524587321e-29', unit: 'm²', category: 'Fizik'),
    PhysicalConstant(symbol: 'λ_c', name: 'Compton Dalga Boyu', value: '2.42631023867e-12', unit: 'm', category: 'Fizik'),
    PhysicalConstant(symbol: 'E_h', name: 'Hartree Enerjisi', value: '4.3597447222071e-18', unit: 'J', category: 'Fizik'),
    PhysicalConstant(symbol: 'G_0', name: 'İletkenlik Kuantumu', value: '7.748091729e-5', unit: 'S', category: 'Fizik'),
    PhysicalConstant(symbol: 'Φ_0', name: 'Manyetik Akı Kuantumu', value: '2.067833848e-15', unit: 'Wb', category: 'Fizik'),
    PhysicalConstant(symbol: 'R_K', name: 'von Klitzing Sabiti', value: '25812.80745', unit: 'Ω', category: 'Fizik'),
    PhysicalConstant(symbol: 'K_J', name: 'Josephson Sabiti', value: '4.835978484e14', unit: 'Hz/V', category: 'Fizik'),
    PhysicalConstant(symbol: 'σ_sb', name: 'Stefan-Boltzmann Sabiti', value: '5.670374419e-8', unit: 'W/m²·K⁴', category: 'Fizik'),
    PhysicalConstant(symbol: 'b_wien', name: 'Wien Kayma Sabiti', value: '0.002897771955', unit: 'm·K', category: 'Fizik'),
    PhysicalConstant(symbol: 'm_P', name: 'Planck Kütlesi', value: '2.176434e-8', unit: 'kg', category: 'Fizik'),
    PhysicalConstant(symbol: 'l_P', name: 'Planck Uzunluğu', value: '1.616255e-35', unit: 'm', category: 'Fizik'),
    PhysicalConstant(symbol: 't_P', name: 'Planck Zamanı', value: '5.391247e-44', unit: 's', category: 'Fizik'),

    // --- Kimya ---
    PhysicalConstant(symbol: 'N_A', name: 'Avogadro Sabiti', value: '6.02214076e23', unit: '1/mol', category: 'Kimya'),
    PhysicalConstant(symbol: 'R_gas', name: 'Gaz Sabiti', value: '8.314462618', unit: 'J/mol·K', category: 'Kimya'),
    PhysicalConstant(symbol: 'F_faraday', name: 'Faraday Sabiti', value: '96485.33212', unit: 'C/mol', category: 'Kimya'),
    PhysicalConstant(symbol: 'V_m', name: 'İdeal Gaz Molar Hacmi (Standart)', value: '0.0224139695', unit: 'm³/mol', category: 'Kimya'),
    PhysicalConstant(symbol: 'atm', name: 'Standart Atmosfer Basıncı', value: '101325', unit: 'Pa', category: 'Kimya'),
    PhysicalConstant(symbol: 'u_amu', name: 'Birleşik Atomik Kütle Birimi (amu)', value: '1.6605390666e-27', unit: 'kg', category: 'Kimya'),
    PhysicalConstant(symbol: 'n_0', name: 'Loschmidt Sabiti', value: '2.686780111e25', unit: '1/m³', category: 'Kimya'),
    PhysicalConstant(symbol: 'M_u', name: 'Molar Kütle Sabiti', value: '0.00099999999965', unit: 'kg/mol', category: 'Kimya'),
    PhysicalConstant(symbol: 'c_1', name: 'Birinci Radyasyon Sabiti', value: '3.741771852e-16', unit: 'W·m²', category: 'Kimya'),
    PhysicalConstant(symbol: 'c_2', name: 'İkinci Radyasyon Sabiti', value: '0.01438776877', unit: 'm·K', category: 'Kimya'),
  ];
}
