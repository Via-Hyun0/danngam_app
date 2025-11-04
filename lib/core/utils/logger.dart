import 'package:logger/logger.dart';

/// Global Logger Instance
///
/// 앱 전체에서 사용할 수 있는 logger 인스턴스를 제공합니다.
///
/// 사용 예시:
/// ```dart
/// import 'package:danngam_app/core/utils/logger.dart';
///
/// appLogger.d('Debug message');
/// appLogger.i('Info message');
/// appLogger.w('Warning message');
/// appLogger.e('Error message', error: error, stackTrace: stackTrace);
/// ```
///
/// 로그 레벨:
/// - `Level.debug`: 디버그 메시지 (개발 환경에서만 표시)
/// - `Level.info`: 일반 정보 메시지
/// - `Level.warning`: 경고 메시지
/// - `Level.error`: 에러 메시지
/// - `Level.fatal`: 치명적인 에러 메시지
final Logger appLogger = Logger(
  printer: PrettyPrinter(
    methodCount: 2, // 호출 스택 표시 개수
    errorMethodCount: 8, // 에러 발생 시 호출 스택 표시 개수
    lineLength: 120, // 한 줄의 최대 길이
    colors: true, // 컬러 출력 사용
    printEmojis: true, // 이모지 사용
    printTime: true, // 시간 출력
  ),
  level: Level.debug, // 개발 환경: debug, 프로덕션: info로 변경 권장
);

/// Simplified Logger for Production
///
/// 프로덕션 환경에서는 이 logger를 사용하여 간결한 로그 출력
final Logger productionLogger = Logger(
  printer: SimplePrinter(
    printTime: true,
    colors: false,
  ),
  level: Level.info,
);
