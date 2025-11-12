import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/shared/models/work.dart';
import 'package:danngam_app/shared/models/work_log.dart';
import 'package:danngam_app/features/partners/views/work_start_confirmation_bottom_sheet.dart';
import 'package:danngam_app/features/partners/views/work_log_form_bottom_sheet.dart';
import 'package:danngam_app/features/partners/views/dialogs/review_dialog.dart';

/// 진행 작업 상세 화면
/// 파트너 탭의 진행중/완료 작업 상세 정보 표시
/// 공고문 상세(JobDetailScreen)와 구분됨
class WorkDetailScreen extends StatefulWidget {
  final String workId;

  const WorkDetailScreen({
    super.key,
    required this.workId,
  });

  @override
  State<WorkDetailScreen> createState() => _WorkDetailScreenState();
}

class _WorkDetailScreenState extends State<WorkDetailScreen> {
  late Work _work;

  @override
  void initState() {
    super.initState();
    _loadWorkData();
  }

  /// 작업 데이터 로드
  void _loadWorkData() {
    _work = DummyData.getWorkById(widget.workId);
  }

  /// 상태 라벨
  String _getStatusLabel() {
    switch (_work.status) {
      case 'today':
        return 'Today';
      case 'scheduled':
        return '예정';
      case 'in-progress':
        return '진행중';
      case 'inspection':
        return '검수중';
      case 'completed':
        return '완료';
      default:
        return '';
    }
  }

  /// 상태 배지 위젯
  Widget _buildStatusBadge(String status) {
    Color bgColor;
    switch (status) {
      case 'today':
      case 'in-progress':
        bgColor = AppTheme.grey900;
        break;
      case 'scheduled':
        bgColor = AppTheme.grey600;
        break;
      case 'inspection':
        bgColor = AppTheme.grey700;
        break;
      case 'completed':
        bgColor = AppTheme.grey500;
        break;
      default:
        bgColor = AppTheme.grey600;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 6,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        _getStatusLabel(),
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: AppTheme.white,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: false,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _work.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              _buildStatusBadge(_work.status),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.more_vert),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('메뉴 (구현 예정)'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),
          ],
          bottom: TabBar(
            labelColor: AppTheme.grey900,
            unselectedLabelColor: AppTheme.grey500,
            indicatorColor: AppTheme.grey900,
            indicatorWeight: 2,
            tabs: const [
              Tab(text: '작업 정보'),
              Tab(text: '작업 일지'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildWorkInfoTab(),
            _buildWorkLogTab(),
          ],
        ),
        bottomNavigationBar: _buildBottomActions(),
      ),
    );
  }

  /// 탭 1: 작업 정보
  Widget _buildWorkInfoTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. 작업 정보 섹션
          _buildWorkInfoSection(),
          const SizedBox(height: 20),

          // 2. 상대방 정보 섹션
          _buildPartnerInfoSection(),
          const SizedBox(height: 20),

          // 3. 진행률 섹션 (진행중/완료만 표시)
          if (_work.status == 'in-progress' || _work.status == 'completed')
            _buildProgressSection(),
        ],
      ),
    );
  }

  /// 탭 2: 작업 일지
  Widget _buildWorkLogTab() {
    final workLogs = DummyData.getWorkLogsForWork(widget.workId);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. 작업 요약 통계 (진행중/완료만 표시)
          if (_work.status == 'in-progress' || _work.status == 'completed')
            _buildWorkSummaryCard(workLogs),

          if (_work.status == 'in-progress' || _work.status == 'completed')
            const SizedBox(height: 20),

          // 2. 헤더
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Text(
                    '작업 일지',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.grey900,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppTheme.grey900,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${workLogs.length}건',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.white,
                      ),
                    ),
                  ),
                ],
              ),
              // 파트너 + 진행중일 때만 표시
              if (_work.role == 'partner' && _work.status == 'in-progress')
                OutlinedButton(
                  onPressed: _handleCreateWorkLog,
                  style: OutlinedButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    side: BorderSide(color: AppTheme.grey300),
                  ),
                  child: const Text(
                    '작성',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey900,
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 16),

          // 3. 일지 목록 (전체 표시)
          if (workLogs.isEmpty)
            _buildEmptyState()
          else
            ...workLogs.map(
              (log) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _buildWorkLogItem(log),
              ),
            ),
        ],
      ),
    );
  }

  /// 1. 작업 정보 섹션
  Widget _buildWorkInfoSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.grey100,
        border: Border.all(color: AppTheme.grey300, width: 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 섹션 헤더
          Row(
            children: [
              Icon(Icons.info_outline, size: 20, color: AppTheme.grey700),
              const SizedBox(width: 8),
              const Text(
                '작업 정보',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // 작업 기간
          _buildInfoRow(
            Icons.calendar_today,
            '작업 기간',
            _work.dateRange,
          ),
          const SizedBox(height: 12),

          // 위치
          _buildInfoRow(
            Icons.location_on,
            '위치',
            _work.location,
          ),
          const SizedBox(height: 12),

          // 시급
          _buildInfoRow(
            Icons.attach_money,
            '시급',
            '${_work.hourlyRate}만원',
          ),
          const SizedBox(height: 12),

          // 총 예상 비용
          _buildInfoRow(
            Icons.account_balance_wallet,
            '총 예상 비용',
            '${_work.totalCost}만원',
          ),
        ],
      ),
    );
  }

  /// 정보 행 (아이콘 + 라벨 + 값)
  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppTheme.grey600),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: AppTheme.grey600,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppTheme.grey900,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  /// 2. 상대방 정보 섹션
  Widget _buildPartnerInfoSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.grey100,
        border: Border.all(color: AppTheme.grey300, width: 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 섹션 헤더
          Row(
            children: [
              Icon(Icons.person_outline, size: 20, color: AppTheme.grey700),
              const SizedBox(width: 8),
              Text(
                _work.role == 'partner' ? '농가 정보' : '파트너 정보',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // 상대방 카드
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppTheme.grey300),
            ),
            child: Row(
              children: [
                // 아바타
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    color: AppTheme.grey200,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 28,
                    color: AppTheme.grey700,
                  ),
                ),
                const SizedBox(width: 12),

                // 정보
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _work.partnerName,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.grey900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _work.role == 'partner' ? '농가' : '파트너',
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppTheme.grey600,
                        ),
                      ),
                    ],
                  ),
                ),

                // 프로필 보기 버튼
                SizedBox(
                  height: 36,
                  child: OutlinedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('프로필 보기 (구현 예정)'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      side: BorderSide(color: AppTheme.grey300),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: const Text(
                      '프로필',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.grey700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 3. 진행률 섹션
  Widget _buildProgressSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.grey100,
        border: Border.all(color: AppTheme.grey300, width: 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 섹션 헤더
          Row(
            children: [
              Icon(Icons.trending_up, size: 20, color: AppTheme.grey700),
              const SizedBox(width: 8),
              const Text(
                '작업 진행률',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey900,
                ),
              ),
              const Spacer(),
              Text(
                '${_work.progress}%',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.grey900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // 진행률 바
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: _work.progress / 100,
              minHeight: 8,
              backgroundColor: AppTheme.grey300,
              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.grey900),
            ),
          ),
          const SizedBox(height: 12),

          // 작업 시간
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '누적 작업 시간',
                style: TextStyle(
                  fontSize: 13,
                  color: AppTheme.grey600,
                ),
              ),
              Text(
                '${_work.totalHours}시간',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.grey900,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 작업 요약 통계 카드
  Widget _buildWorkSummaryCard(List<WorkLog> workLogs) {
    // 누적 작업 시간 계산
    final totalHours = workLogs.fold<double>(
      0,
      (sum, log) => sum + log.hours,
    );

    // 총 예상 비용 계산
    final totalCost = (totalHours * _work.hourlyRate * 10000).toInt();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.grey100,
        border: Border.all(color: AppTheme.grey400, width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // 진행률 섹션
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.pie_chart, size: 16, color: AppTheme.grey700),
                        const SizedBox(width: 6),
                        const Text(
                          '진행률',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.grey700,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '${_work.progress}%',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.grey900,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: LinearProgressIndicator(
                    value: _work.progress / 100,
                    backgroundColor: AppTheme.grey300,
                    color: AppTheme.grey900,
                    minHeight: 10,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // 통계 그리드 (2x2)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildStatItem(
                        icon: Icons.schedule,
                        label: '누적 작업 시간',
                        value: '${totalHours.toStringAsFixed(1)}시간',
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _buildStatItem(
                        icon: Icons.description,
                        label: '작성된 일지',
                        value: '${workLogs.length}건',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: _buildStatItem(
                        icon: Icons.payments,
                        label: '시급',
                        value: '₩${_work.hourlyRate}만원',
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _buildStatItem(
                        icon: Icons.account_balance_wallet,
                        label: '총 예상 비용',
                        value:
                            '₩${NumberFormat('#,###').format(totalCost ~/ 10000)}만원',
                        isHighlight: true,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 통계 아이템
  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    bool isHighlight = false,
  }) {
    return Container(
      padding: isHighlight
          ? const EdgeInsets.only(left: 12)
          : EdgeInsets.zero,
      decoration: isHighlight
          ? BoxDecoration(
              border: Border(
                left: BorderSide(color: AppTheme.grey900, width: 2),
              ),
            )
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: AppTheme.grey600),
              const SizedBox(width: 4),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppTheme.grey600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: isHighlight ? 18 : 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.grey900,
            ),
          ),
        ],
      ),
    );
  }

  /// 빈 상태 디자인
  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(Icons.description_outlined, size: 64, color: AppTheme.grey400),
          const SizedBox(height: 16),
          const Text(
            '작성된 일지가 없습니다',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey600,
            ),
          ),
          const SizedBox(height: 8),
          if (_work.role == 'partner' && _work.status == 'in-progress')
            const Text(
              '작업을 시작하고 일지를 작성해보세요',
              style: TextStyle(
                fontSize: 13,
                color: AppTheme.grey500,
              ),
            ),
        ],
      ),
    );
  }

  /// 작업 일지 아이템
  Widget _buildWorkLogItem(WorkLog log) {
    final isPrepWork = log.isPrepWork ?? false;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isPrepWork ? AppTheme.grey100 : AppTheme.white,
        border: Border.all(
          color: isPrepWork ? AppTheme.grey400 : AppTheme.grey300,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 헤더: 날짜 + 작업 시간/진행률
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 날짜 + N일차
                  Row(
                    children: [
                      Icon(Icons.calendar_today,
                          size: 14, color: AppTheme.grey700),
                      const SizedBox(width: 4),
                      Text(
                        isPrepWork
                            ? '${log.date} (사전 준비)'
                            : '${log.date} (${log.dayNumber}일차)',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.grey900,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // 작업 시간 + 진행률 변화
                  Row(
                    children: [
                      Icon(Icons.schedule, size: 12, color: AppTheme.grey600),
                      const SizedBox(width: 4),
                      Text(
                        '${log.hours}시간',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.grey600,
                        ),
                      ),
                      if (!isPrepWork) ...[
                        const SizedBox(width: 8),
                        const Text(
                          '|',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.grey400,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(Icons.trending_up,
                            size: 12, color: AppTheme.grey600),
                        const SizedBox(width: 4),
                        Text(
                          '${log.progressBefore}% → ${log.progressAfter}%',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.grey600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 12),

          // 작업 내용
          Text(
            log.content,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.grey900,
              height: 1.6,
            ),
          ),

          // 사진이 있으면 표시
          if (log.photos.isNotEmpty) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.image, size: 14, color: AppTheme.grey600),
                const SizedBox(width: 4),
                Text(
                  '사진 ${log.photos.length}장',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.grey600,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  /// 하단 액션 버튼
  Widget _buildBottomActions() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.white,
        border: Border(
          top: BorderSide(color: AppTheme.grey300, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // 채팅하기 버튼
            Expanded(
              child: OutlinedButton(
                onPressed: _handleChat,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: BorderSide(color: AppTheme.grey400),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  '채팅하기',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.grey900,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),

            // 주요 액션 버튼 (역할 + 상태별)
            Expanded(
              child: _buildPrimaryActionButton(),
            ),
          ],
        ),
      ),
    );
  }

  /// 주요 액션 버튼 (역할 + 상태별)
  Widget _buildPrimaryActionButton() {
    String label;
    VoidCallback onPressed;

    if (_work.role == 'partner') {
      // 파트너 입장
      if (_work.status == 'in-progress') {
        label = '일지 작성';
        onPressed = _handleCreateWorkLog;
      } else if (_work.status == 'completed') {
        label = '일지 상세';
        onPressed = _handleViewWorkLogs;
      } else {
        label = '작업 시작하기';
        onPressed = _handleStartWork;
      }
    } else {
      // 농가 입장
      if (_work.status == 'in-progress') {
        label = '진행 확인';
        onPressed = () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('진행 확인 (구현 예정)'),
              duration: Duration(seconds: 2),
            ),
          );
        };
      } else if (_work.status == 'completed') {
        label = '후기 작성';
        onPressed = () {
          ReviewDialog.show(
            context,
            work: _work,
            onSubmit: () {
              setState(() {
                // UI 업데이트 필요 시
              });
            },
          );
        };
      } else {
        label = '작업 대기';
        onPressed = () {};
      }
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        backgroundColor: AppTheme.grey900,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppTheme.white,
        ),
      ),
    );
  }

  /// 채팅하기
  void _handleChat() {
    // Work의 jobId로 ChatRoom 찾기
    final chatRoom = DummyData.dummyChatRooms.firstWhere(
      (room) => room.jobId == _work.jobId,
      orElse: () => throw Exception('ChatRoom not found'),
    );

    // 채팅방으로 이동
    context.push('/chats/${chatRoom.id}');
  }

  /// 일지 작성
  void _handleCreateWorkLog() {
    WorkLogFormBottomSheet.show(
      context,
      work: _work,
      onSubmit: () {
        setState(() {
          // Bottom Sheet에서 이미 DummyData에 추가했으므로
          // 여기서는 UI만 refresh
        });
      },
    );
  }

  /// 일지 상세 보기
  void _handleViewWorkLogs() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('일지 전체 보기 (구현 예정)'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  /// 작업 시작하기
  void _handleStartWork() {
    WorkStartConfirmationBottomSheet.show(
      context,
      work: _work,
      onConfirm: _confirmStartWork,
    );
  }

  /// 작업 시작 확인
  void _confirmStartWork() {
    setState(() {
      // TODO: 실제로는 상태를 'in-progress'로 업데이트하고 서버에 저장
      _work = _work.copyWith(status: 'in-progress');
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('작업이 시작되었습니다'),
        duration: Duration(seconds: 2),
        backgroundColor: AppTheme.grey900,
      ),
    );
  }
}
