import 'package:bigul_payment_module/core/constants/colors.dart';
import 'package:bigul_payment_module/core/constants/styles.dart';
import 'package:bigul_payment_module/presentation/widgets/transaction_list.dart';
import 'package:flutter/material.dart';

class TransactionScreen extends StatelessWidget {
  // Sample data for demonstration
  static final List<TransactionItem> items = [
    TransactionItem(
      date: DateTime.now(),
      bankName: 'HDFC Bank',
      accountNumber: 'XXXX1234',
      amount: 5000,
      success: true,
    ),
    TransactionItem(
      date: DateTime.now().subtract(Duration(days: 1)),
      bankName: 'ICICI Bank',
      accountNumber: 'XXXX5678',
      amount: 2500,
      success: false,
    ),
    TransactionItem(
      date: DateTime.now().subtract(Duration(days: 2)),
      bankName: 'SBI',
      accountNumber: 'XXXX9876',
      amount: 10000,
      success: true,
    ),
  ];
  const TransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.grey[100],
        title: Text(
          'Transaction ',
          style: appBarTextStyle,
        ),
      ),
      body: SafeArea(
          child: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            TabBar(
              labelColor: AppColors.secondaryColor,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.blue,
              indicatorWeight: 3.0,
              indicatorSize: TabBarIndicatorSize.values[0],
              dividerColor: Colors.grey[300],
              labelStyle: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
              tabs: [
                Tab(text: 'Fund Added'),
                Tab(text: 'Withdrawn'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  Center(child: TransactionListWidget(items: items)),
                  Center(child: TransactionListWidget(items: items)),
                ],
              ),
            ),
          ],
        ),
      )),
    );
  }
}
