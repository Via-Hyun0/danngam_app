import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/core/theme/app_theme.dart';

/// 지도 마커 클릭 시 표시되는 팝업 위젯
/// HTML 참조: docs/html/danngam-app-홈.html (라인 631-722)
/// - 제목 + 닫기 버튼
/// - 거리 표시
/// - 기본 정보 (작업 일정, 금액)
/// - 상세보기 버튼
class MapPopupWidget extends StatefulWidget {
  final Job job;
  final VoidCallback onClose;
  final VoidCallback onDetail;

  const MapPopupWidget({
    super.key,
    required this.job,
    required this.onClose,
    required this.onDetail,
  });

  @override
  State<MapPopupWidget> createState() => _MapPopupWidgetState();
}

class _MapPopupWidgetState extends State<MapPopupWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppTheme.grey900.withValues(alpha: 0.2),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 헤더 (제목 + 닫기 버튼)
              _buildHeader(),

              const SizedBox(height: 12),

              // 기본 정보 (일정, 금액)
              _buildInfo(),

              const SizedBox(height: 12),

              // 상세보기 버튼
              _buildDetailButton(),
            ],
          ),
        ),
      ),
    );
  }

  /// 헤더 (제목 + 닫기 버튼)
  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 농장명
              Text(
                widget.job.farmName,
                style: TextStyle(
                  fontSize: 12,
                  color: AppTheme.grey600,
                ),
              ),
              const SizedBox(height: 4),

              // 제목
              Text(
                widget.job.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey900,
                ),
              ),
              const SizedBox(height: 4),

              // 거리 + 상태
              Row(
                children: [
                  Icon(
                    Icons.location_on,
                    size: 14,
                    color: AppTheme.grey700,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${widget.job.distance}km',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey700,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.fiber_manual_record,
                    size: 6,
                    color: AppTheme.grey400,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _getStatusText(widget.job.status),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // 닫기 버튼
        IconButton(
          onPressed: widget.onClose,
          icon: Icon(
            Icons.close,
            size: 24,
            color: AppTheme.grey600,
          ),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
      ],
    );
  }

  /// 기본 정보 (일정, 금액)
  Widget _buildInfo() {
    return Row(
      children: [
        // 작업 일정
        Icon(
          Icons.calendar_today,
          size: 14,
          color: AppTheme.grey600,
        ),
        const SizedBox(width: 4),
        Text(
          widget.job.date,
          style: TextStyle(
            fontSize: 13,
            color: AppTheme.grey600,
          ),
        ),
        const SizedBox(width: 12),

        // 금액
        Icon(
          Icons.payments,
          size: 14,
          color: AppTheme.grey600,
        ),
        const SizedBox(width: 4),
        Text(
          widget.job.price,
          style: TextStyle(
            fontSize: 13,
            color: AppTheme.grey600,
          ),
        ),
      ],
    );
  }

  /// 상세보기 버튼
  Widget _buildDetailButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: widget.onDetail,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.grey900,
          foregroundColor: AppTheme.white,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: const Text(
          '상세보기',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  /// 상태 텍스트 변환 (임시)
  String _getStatusText(String status) {
    switch (status) {
      case 'pending':
        return '모집중';
      case 'matched':
        return '매칭됨';
      case 'in_progress':
        return '진행중';
      case 'completed':
        return '완료';
      default:
        return '모집중';
    }
  }
}
