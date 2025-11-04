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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppBar(
            title: Text(_showCitySelection ? '시/군/구 선택' : '시/도 선택'),
            leading: _showCitySelection
                ? IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: _goBackToProvinces,
                  )
                : IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
            actions: _showCitySelection && _selectedCity != null
                ? [
                    TextButton(
                      onPressed: _complete,
                      child: const Text('완료'),
                    ),
                  ]
                : null,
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
