import 'package:bigul_payment_module/presentation/widgets/transaction_card.dart';
import 'package:flutter/material.dart';

class TransactionItem {
  final DateTime date;
  final String bankName;
  final String accountNumber;
  final int amount;
  final bool success;

  TransactionItem({
    required this.date,
    required this.bankName,
    required this.accountNumber,
    required this.amount,
    this.success = true,
  });
}

class TransactionListWidget extends StatelessWidget {
  // This could be fetched from an API or a database
  final List<TransactionItem> items;

  const TransactionListWidget({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return TransactionCard(
          date: item.date,
          bankName: item.bankName,
          accountNumber: item.accountNumber,
          amount: item.amount,
          success: item.success,
        );
      },
    );
  }
}
