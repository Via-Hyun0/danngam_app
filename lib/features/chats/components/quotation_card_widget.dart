import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:danngam_app/shared/models/quotation.dart';
import 'package:danngam_app/features/chats/views/dialogs/quotation_detail_dialog.dart';

class QuotationCardWidget extends StatelessWidget {
  final Quotation quotation;

  const QuotationCardWidget({
    super.key,
    required this.quotation,
  });

  @override
  Widget build(BuildContext context) {
    final amountFormatter = NumberFormat('#,###');
    final dateFormatter = DateFormat('M/d');

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      child: InkWell(
        onTap: () => _showQuotationDetail(context),
        borderRadius: BorderRadius.circular(12.0),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            border: Border.all(color: Colors.grey[400]!),
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Icon(Icons.description_outlined, color: Colors.grey[800]),
                  const SizedBox(width: 8),
                  Text(
                    '견적서',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[900],
                    ),
                  ),
                  const Spacer(),
                  Icon(Icons.chevron_right, color: Colors.grey[600]),
                ],
              ),
              const SizedBox(height: 12),

              // Amount
              Row(
                children: [
                  Text(
                    '금액',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${amountFormatter.format(quotation.proposedAmount)}원',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[900],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Work Period
              Row(
                children: [
                  Text(
                    '작업 기간',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${dateFormatter.format(quotation.availableDates.startDate)} ~ ${dateFormatter.format(quotation.availableDates.endDate)}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[900],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Equipment Count
              Row(
                children: [
                  Text(
                    '장비',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${quotation.equipmentIds.length}개',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[900],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showQuotationDetail(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => QuotationDetailDialog(quotation: quotation),
    );
  }
}
