import 'package:flutter/material.dart';
import 'package:danngam_app/core/constants/regions.dart';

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
        borderRadius: BorderRadius.circular(28),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              border: Border(
                bottom: BorderSide(
                  color: Theme.of(context).dividerColor,
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(_showCitySelection ? Icons.arrow_back : Icons.close),
                  onPressed: _showCitySelection ? _goBackToProvinces : () => Navigator.pop(context),
                ),
                Expanded(
                  child: Text(
                    _showCitySelection ? '시/군/구 선택' : '시/도 선택',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                if (_showCitySelection && _selectedCity != null)
                  TextButton(
                    onPressed: _complete,
                    child: const Text('완료'),
                  )
                else
                  const SizedBox(width: 48),
              ],
            ),
          ),
          Flexible(
            child: SingleChildScrollView(
              child: _showCitySelection
                  ? _buildCitySelection()
                  : _buildProvinceSelection(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProvinceSelection() {
    return Column(
      children: Regions.provinces.map((province) {
        return RadioListTile<String>(
          title: Text(province),
          value: province,
          groupValue: _selectedProvince,
          onChanged: (value) {
            if (value != null) {
              _selectProvince(value);
            }
          },
        );
      }).toList(),
    );
  }

  Widget _buildCitySelection() {
    if (_selectedProvince == null) return const SizedBox.shrink();

    final cities = Regions.getCities(_selectedProvince!);

    return Column(
      children: cities.map((city) {
        return RadioListTile<String>(
          title: Text(city),
          value: city,
          groupValue: _selectedCity,
          onChanged: (value) {
            if (value != null) {
              _selectCity(value);
            }
          },
        );
      }).toList(),
    );
  }
}
