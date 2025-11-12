import 'package:flutter/material.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/constants/regions.dart';

/// 지역 선택 다이얼로그
/// 시/도 선택 → 시/군/구 선택 (2단계)
class RegionPickerDialog extends StatefulWidget {
  const RegionPickerDialog({super.key});

  @override
  State<RegionPickerDialog> createState() => _RegionPickerDialogState();
}

class _RegionPickerDialogState extends State<RegionPickerDialog> {
  String? _selectedProvince;
  String? _selectedCity;
  bool _showCitySelection = false;

  void _selectProvince(String province) {
    setState(() {
      _selectedProvince = province;
      _selectedCity = null;
      _showCitySelection = true;
    });
  }

  void _selectCity(String city) {
    setState(() {
      _selectedCity = city;
    });
  }

  void _goBackToProvinces() {
    setState(() {
      _showCitySelection = false;
      _selectedCity = null;
    });
  }

  void _complete() {
    if (_selectedProvince != null && _selectedCity != null) {
      Navigator.pop(context, '$_selectedProvince $_selectedCity');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 헤더
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            decoration: BoxDecoration(
              color: AppTheme.white,
              border: Border(
                bottom: BorderSide(
                  color: AppTheme.grey300,
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(
                    _showCitySelection ? Icons.arrow_back : Icons.close,
                    color: AppTheme.grey900,
                  ),
                  onPressed: _showCitySelection
                      ? _goBackToProvinces
                      : () => Navigator.pop(context),
                ),
                Expanded(
                  child: Text(
                    _showCitySelection ? '시/군/구 선택' : '시/도 선택',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.grey900,
                    ),
                  ),
                ),
                if (_showCitySelection && _selectedCity != null)
                  TextButton(
                    onPressed: _complete,
                    style: TextButton.styleFrom(
                      foregroundColor: AppTheme.grey900,
                    ),
                    child: const Text(
                      '완료',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  )
                else
                  const SizedBox(width: 48),
              ],
            ),
          ),

          // 지역 리스트
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.6,
              ),
              child: SingleChildScrollView(
                child: _showCitySelection
                    ? _buildCitySelection()
                    : _buildProvinceSelection(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 시/도 선택 리스트
  Widget _buildProvinceSelection() {
    return Column(
      children: Regions.provinces.map((province) {
        final isSelected = _selectedProvince == province;
        return RadioListTile<String>(
          title: Text(
            province,
            style: TextStyle(
              color: isSelected ? AppTheme.grey900 : AppTheme.grey700,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
          value: province,
          groupValue: _selectedProvince,
          onChanged: (value) {
            if (value != null) {
              _selectProvince(value);
            }
          },
          activeColor: AppTheme.grey900,
        );
      }).toList(),
    );
  }

  /// 시/군/구 선택 리스트
  Widget _buildCitySelection() {
    if (_selectedProvince == null) return const SizedBox.shrink();

    final cities = Regions.getCities(_selectedProvince!);

    return Column(
      children: cities.map((city) {
        final isSelected = _selectedCity == city;
        return RadioListTile<String>(
          title: Text(
            city,
            style: TextStyle(
              color: isSelected ? AppTheme.grey900 : AppTheme.grey700,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
          value: city,
          groupValue: _selectedCity,
          onChanged: (value) {
            if (value != null) {
              _selectCity(value);
            }
          },
          activeColor: AppTheme.grey900,
        );
      }).toList(),
    );
  }
}
