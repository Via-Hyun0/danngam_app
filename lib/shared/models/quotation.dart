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
  });
}
