import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../calculator/presentation/providers/calculator_provider.dart';
import '../domain/constants_table.dart';

/// Fiziksel, kimyasal ve matematiksel sabitlerin listelendiği ekran.
class ConstantsScreen extends StatefulWidget {
  const ConstantsScreen({super.key});

  @override
  State<ConstantsScreen> createState() => _ConstantsScreenState();
}

class _ConstantsScreenState extends State<ConstantsScreen> {
  String _selectedCategory = 'Tümü';
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Arama sorgusuna ve kategoriye göre filtreleme yap
    final filteredList = ConstantsTable.constants.where((c) {
      final matchesCategory = _selectedCategory == 'Tümü' || c.category == _selectedCategory;
      final matchesSearch = c.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          c.symbol.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    final categories = ['Tümü', 'Fizik', 'Kimya', 'Matematik'];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Mühendislik Sabitleri',
          style: TextStyle(
            fontFamily: 'Outfit',
            color: isDark ? AppColors.textPrimary : AppColors.lightTextPrimary,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: Column(
            children: [
              // 1. Arama Çubuğu
              TextField(
                onChanged: (val) {
                  setState(() {
                    _searchQuery = val;
                  });
                },
                style: TextStyle(fontFamily: 'Outfit', color: isDark ? AppColors.textPrimary : AppColors.lightTextPrimary),
                decoration: InputDecoration(
                  hintText: 'Sabit adı veya sembolü ara...',
                  hintStyle: TextStyle(fontFamily: 'Outfit', color: isDark ? AppColors.textSecondary : AppColors.lightTextSecondary),
                  prefixIcon: Icon(Icons.search, color: isDark ? AppColors.textSecondary : AppColors.lightTextSecondary),
                  filled: true,
                  fillColor: isDark ? AppColors.darkSurface : AppColors.lightSurfaceVariant,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 12.h),

              // 2. Kategori Filtreleme Barı
              SizedBox(
                height: 38.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final cat = categories[index];
                    final isSelected = _selectedCategory == cat;
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: ChoiceChip(
                        label: Text(
                          cat,
                          style: TextStyle(
                            fontFamily: 'Outfit',
                            color: isSelected 
                                ? AppColors.darkBackground 
                                : (isDark ? AppColors.textSecondary : AppColors.lightTextSecondary),
                            fontWeight: FontWeight.bold,
                            fontSize: 12.sp,
                          ),
                        ),
                        selected: isSelected,
                        selectedColor: isDark ? AppColors.accentBlue : AppColors.accentBlueDark,
                        backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurfaceVariant,
                        showCheckmark: false,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          side: BorderSide(
                            color: isSelected 
                                ? (isDark ? AppColors.accentBlue : AppColors.accentBlueDark) 
                                : (isDark ? AppColors.textSecondary.withOpacity(0.1) : AppColors.lightTextSecondary.withOpacity(0.1))
                          ),
                        ),
                        onSelected: (selected) {
                          if (selected) {
                            setState(() {
                              _selectedCategory = cat;
                            });
                          }
                        },
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 12.h),

              // 3. Sabitler Listesi
              Expanded(
                child: filteredList.isEmpty
                    ? Center(
                        child: Text(
                          'Eşleşen sabit bulunamadı.',
                          style: TextStyle(
                            fontFamily: 'Outfit', 
                            color: isDark ? AppColors.textSecondary : AppColors.lightTextSecondary, 
                            fontSize: 14.sp
                          ),
                        ),
                      )
                    : ListView.builder(
                        itemCount: filteredList.length,
                        itemBuilder: (context, index) {
                          final item = filteredList[index];
                          return _buildConstantCard(context, item);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Her bir sabitin kart tasarımı
  Widget _buildConstantCard(BuildContext context, PhysicalConstant item) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Consumer(
      builder: (context, ref, child) {
        return Card(
          color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
          margin: EdgeInsets.symmetric(vertical: 6.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
            side: BorderSide(color: (isDark ? AppColors.textSecondary : AppColors.lightTextSecondary).withOpacity(0.15)),
          ),
          child: ListTile(
            onTap: () {
              // Değeri ana hesap makinesine ekle
              ref.read(calculatorProvider.notifier).append(item.value);
              
              // Panoya kopyala (Kullanıcı kolaylığı için yedek)
              Clipboard.setData(ClipboardData(text: item.value));

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '${item.name} (${item.value}) hesap makinesine eklendi.',
                    style: TextStyle(fontFamily: 'Outfit', color: isDark ? Colors.white : AppColors.lightTextPrimary),
                  ),
                  backgroundColor: isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant,
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            leading: Container(
              width: 50.w,
              height: 50.h,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Center(
                child: Text(
                  item.symbol,
                  style: TextStyle(
                    fontFamily: 'JetBrains Mono',
                    color: isDark ? AppColors.accentBlue : AppColors.accentBlueDark,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            title: Text(
              item.name,
              style: TextStyle(
                fontFamily: 'Outfit',
                color: isDark ? AppColors.textPrimary : AppColors.lightTextPrimary,
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 4.h),
                Text(
                  item.value,
                  style: TextStyle(
                    fontFamily: 'JetBrains Mono',
                    color: AppColors.operatorColor,
                    fontSize: 12.sp,
                  ),
                ),
                if (item.unit != '-') ...[
                  SizedBox(height: 2.h),
                  Text(
                    'Birim: ${item.unit}',
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      color: isDark ? AppColors.textSecondary : AppColors.lightTextSecondary,
                      fontSize: 11.sp,
                    ),
                  ),
                ],
              ],
            ),
            trailing: Icon(
              Icons.add_circle_outline,
              color: isDark ? AppColors.accentBlue : AppColors.accentBlueDark,
            ),
          ),
        );
      },
    );
  }
}
