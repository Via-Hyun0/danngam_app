import 'package:flutter/material.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/constants/regions.dart';

/// 위치 선택 Bottom Sheet
/// 3단계 드롭다운: 시/도 → 시/군/구 → 읍/면/동
class LocationSelectionBottomSheet extends StatefulWidget {
  /// 초기 선택된 위치 (optional)
  final String? initialLocation;

  const LocationSelectionBottomSheet({
    super.key,
    this.initialLocation,
  });

  @override
  State<LocationSelectionBottomSheet> createState() =>
      _LocationSelectionBottomSheetState();
}

class _LocationSelectionBottomSheetState
    extends State<LocationSelectionBottomSheet> {
  String? _selectedProvince;
  String? _selectedCity;
  String? _selectedDistrict;
  bool _isDirectSelectionExpanded = false; // 직접 선택 섹션 펼침 상태

  @override
  void initState() {
    super.initState();
    // 초기 위치가 있다면 파싱하여 설정
    if (widget.initialLocation != null) {
      _parseInitialLocation(widget.initialLocation!);
    }
  }

  void _parseInitialLocation(String location) {
    // 예: "전북특별자치도 전주시 완산구" 형태로 전달된다고 가정
    final parts = location.split(' ');
    if (parts.isNotEmpty) {
      _selectedProvince = parts[0];
      if (parts.length > 1) {
        _selectedCity = parts[1];
        if (parts.length > 2) {
          _selectedDistrict = parts[2];
        }
      }
    }
  }

  String _getFullLocation() {
    if (_selectedProvince == null) return '';

    String location = _selectedProvince!;
    if (_selectedCity != null) {
      location += ' $_selectedCity';
      if (_selectedDistrict != null) {
        location += ' $_selectedDistrict';
      }
    }
    return location;
  }

  bool get _canApply {
    // 최소한 시/도와 시/군/구가 선택되어야 함
    return _selectedProvince != null && _selectedCity != null;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 드래그 핸들
          Container(
            margin: const EdgeInsets.only(top: 8, bottom: 4),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppTheme.grey300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // 헤더
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '지역 선택',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.black,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: AppTheme.grey700),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),

          const Divider(height: 1, color: AppTheme.grey300),

          // 현재 위치 사용 옵션
          InkWell(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('GPS 기능은 추후 구현 예정'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppTheme.grey100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.my_location,
                      color: AppTheme.grey700,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '현재 위치 사용',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.black,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'GPS를 이용해 자동으로 설정',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.grey600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: AppTheme.grey400,
                  ),
                ],
              ),
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Divider(height: 1, color: AppTheme.grey300),
          ),

          const SizedBox(height: 24),

          // 직접 선택 섹션 (접기/펼치기)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 직접 선택 헤더 (클릭 가능)
                InkWell(
                  onTap: () {
                    setState(() {
                      _isDirectSelectionExpanded = !_isDirectSelectionExpanded;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          '다른 지역 선택',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.grey900,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              '시/도/군/구를 직접 선택',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppTheme.grey600,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(
                              _isDirectSelectionExpanded
                                  ? Icons.expand_less
                                  : Icons.expand_more,
                              color: AppTheme.grey600,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // 드롭다운 영역 (애니메이션)
                AnimatedSize(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                  child: _isDirectSelectionExpanded
                      ? Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: Column(
                            children: [
                              // 1단계: 시/도 선택
                              _buildDropdown(
                                label: '시/도',
                                hint: '시/도 선택',
                                value: _selectedProvince,
                                items: Regions.provinces,
                                onChanged: (value) {
                                  setState(() {
                                    _selectedProvince = value;
                                    _selectedCity = null;
                                    _selectedDistrict = null;
                                  });
                                },
                              ),

                              const SizedBox(height: 12),

                              // 2단계: 시/군/구 선택
                              _buildDropdown(
                                label: '시/군/구',
                                hint: '시/군/구 선택',
                                value: _selectedCity,
                                items: _selectedProvince != null
                                    ? Regions.getCities(_selectedProvince!)
                                    : [],
                                onChanged: (value) {
                                  setState(() {
                                    _selectedCity = value;
                                    _selectedDistrict = null;
                                  });
                                },
                                enabled: _selectedProvince != null,
                              ),

                              const SizedBox(height: 12),

                              // 3단계: 읍/면/동 선택
                              _buildDropdown(
                                label: '읍/면/동',
                                hint: '읍/면/동 선택 (선택사항)',
                                value: _selectedDistrict,
                                items: _selectedCity != null
                                    ? Regions.getDistricts(_selectedCity!)
                                    : [],
                                onChanged: (value) {
                                  setState(() {
                                    _selectedDistrict = value;
                                  });
                                },
                                enabled: _selectedCity != null,
                              ),
                            ],
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // 적용 버튼
          Padding(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 20,
              bottom: 20 + MediaQuery.of(context).padding.bottom,
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _canApply
                    ? () {
                        final location = _getFullLocation();
                        Navigator.of(context).pop(location);
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      _canApply ? AppTheme.grey900 : AppTheme.grey300,
                  foregroundColor: AppTheme.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  _canApply ? '적용 (${_getFullLocation()})' : '지역을 선택하세요',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    bool enabled = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppTheme.grey700,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: enabled ? AppTheme.grey300 : AppTheme.grey200,
            ),
            borderRadius: BorderRadius.circular(8),
            color: enabled ? AppTheme.white : AppTheme.grey100,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              hint: Text(
                hint,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.grey500,
                ),
              ),
              isExpanded: true,
              icon: Icon(
                Icons.arrow_drop_down,
                color: enabled ? AppTheme.grey700 : AppTheme.grey400,
              ),
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.grey900,
              ),
              items: items.isEmpty
                  ? null
                  : items.map((String item) {
                      return DropdownMenuItem<String>(
                        value: item,
                        child: Text(item),
                      );
                    }).toList(),
              onChanged: enabled ? onChanged : null,
            ),
          ),
        ),
      ],
    );
  }
}
