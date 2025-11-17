import 'package:flutter/material.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/constants/regions.dart';

/// LocationPickerDialog (지역 선택 다이얼로그)
/// 2단계 선택: 시/도 → 시/군
class LocationPickerDialog extends StatefulWidget {
  final String? initialProvince;
  final String? initialCity;

  const LocationPickerDialog({
    super.key,
    this.initialProvince,
    this.initialCity,
  });

  @override
  State<LocationPickerDialog> createState() => _LocationPickerDialogState();
}

class _LocationPickerDialogState extends State<LocationPickerDialog> {
  String? _selectedProvince;
  String? _selectedCity;
  List<String> _cities = [];

  @override
  void initState() {
    super.initState();
    _selectedProvince = widget.initialProvince;
    _selectedCity = widget.initialCity;

    if (_selectedProvince != null) {
      _cities = Regions.getCities(_selectedProvince!);
    }
  }

  void _onProvinceChanged(String? province) {
    if (province == null) return;

    setState(() {
      _selectedProvince = province;
      _selectedCity = null; // Reset city when province changes
      _cities = Regions.getCities(province);
    });
  }

  void _onCityChanged(String? city) {
    setState(() {
      _selectedCity = city;
    });
  }

  void _onConfirm() {
    if (_selectedProvince == null || _selectedCity == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('시/도와 시/군을 모두 선택해주세요')),
      );
      return;
    }

    // Return formatted location string: "시/도 시/군"
    final location = '$_selectedProvince $_selectedCity';
    Navigator.of(context).pop(location);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppTheme.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '지역 선택',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.grey900,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(
                    Icons.close,
                    color: AppTheme.grey600,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Province Selector
            const Text(
              '시/도',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey700,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: AppTheme.grey100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppTheme.grey300),
              ),
              child: DropdownButton<String>(
                value: _selectedProvince,
                hint: const Text(
                  '시/도를 선택하세요',
                  style: TextStyle(color: AppTheme.grey600),
                ),
                isExpanded: true,
                underline: const SizedBox(),
                items: Regions.provinces.map((province) {
                  return DropdownMenuItem<String>(
                    value: province,
                    child: Text(
                      province,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.grey900,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: _onProvinceChanged,
              ),
            ),
            const SizedBox(height: 20),

            // City Selector
            const Text(
              '시/군',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey700,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: _selectedProvince == null
                    ? AppTheme.grey200
                    : AppTheme.grey100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppTheme.grey300),
              ),
              child: DropdownButton<String>(
                value: _selectedCity,
                hint: Text(
                  _selectedProvince == null
                      ? '먼저 시/도를 선택하세요'
                      : '시/군을 선택하세요',
                  style: const TextStyle(color: AppTheme.grey600),
                ),
                isExpanded: true,
                underline: const SizedBox(),
                items: _cities.map((city) {
                  return DropdownMenuItem<String>(
                    value: city,
                    child: Text(
                      city,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.grey900,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: _selectedProvince == null ? null : _onCityChanged,
              ),
            ),
            const SizedBox(height: 24),

            // Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.grey700,
                      side: const BorderSide(color: AppTheme.grey300),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      '취소',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _onConfirm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.grey900,
                      foregroundColor: AppTheme.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      '확인',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
