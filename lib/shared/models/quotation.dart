enum QuotationStatus {
  pending,   // 전송됨 (대기중)
  approved,  // 승인됨
  rejected,  // 거절됨
}

class QuotationDates {
  final DateTime startDate;
  final DateTime endDate;

  QuotationDates({
    required this.startDate,
    required this.endDate,
  });
}

class Quotation {
  final String quotationId;
  final String chatRoomId;
  final String jobId;
  final String providerId;

  final int proposedAmount;
  final QuotationDates availableDates;
  final String workPlan;
  final List<String> equipmentIds;

  final DateTime createdAt;
  final QuotationStatus status;
  final DateTime? respondedAt;

  Quotation({
    required this.quotationId,
    required this.chatRoomId,
    required this.jobId,
    required this.providerId,
    required this.proposedAmount,
    required this.availableDates,
    required this.workPlan,
    this.equipmentIds = const [],
    required this.createdAt,
    this.status = QuotationStatus.pending,
    this.respondedAt,
  });

  Quotation copyWith({
    String? quotationId,
    String? chatRoomId,
    String? jobId,
    String? providerId,
    int? proposedAmount,
    QuotationDates? availableDates,
    String? workPlan,
    List<String>? equipmentIds,
    DateTime? createdAt,
    QuotationStatus? status,
    DateTime? respondedAt,
  }) {
    return Quotation(
      quotationId: quotationId ?? this.quotationId,
      chatRoomId: chatRoomId ?? this.chatRoomId,
      jobId: jobId ?? this.jobId,
      providerId: providerId ?? this.providerId,
      proposedAmount: proposedAmount ?? this.proposedAmount,
      availableDates: availableDates ?? this.availableDates,
      workPlan: workPlan ?? this.workPlan,
      equipmentIds: equipmentIds ?? this.equipmentIds,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      respondedAt: respondedAt ?? this.respondedAt,
    );
  }
}
