import 'package:bigul_payment_module/core/constants/styles.dart';
import 'package:bigul_payment_module/presentation/widgets/pledge_list.dart';
import 'package:flutter/material.dart';

class PledgeScreen extends StatelessWidget {
  // Sample data for demonstration
  static final List<PledgeListItem> items = [
    PledgeListItem(title: 'Reliance', quantity: 10, margin: 5000, haircut: 10),
    PledgeListItem(title: 'TCS', quantity: 5, margin: 3000, haircut: 8),
    PledgeListItem(title: 'Infosys', quantity: 8, margin: 4000, haircut: 9),
  ];

  static void onSelectionChanged(List<String> selected) {
    // You can handle the selected items here (e.g., print or update state)
    print('Selected: $selected');
  }

  const PledgeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey[100],
        title: Text(
          'Pledge',
          style: appBarTextStyle,
        ),
      ),
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: DefaultTabController(
          length: 2,
          child: Column(children: [
            TabBar(
              labelColor: Colors.black,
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
                Tab(text: 'Pledge'),
                Tab(text: 'UnPledge'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      PledgeListWidget(
                        items: items,
                        onSelectionChanged: onSelectionChanged,
                      ),
                      Container(
                        width: 328,
                        padding: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          color: Color.fromARGB(90, 25, 228, 177),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.thumb_up_alt_outlined,
                              color: Color(0xff008490),
                              size: 20,
                            ),
                            Text(
                                '71k+ users have already pledged their \n assets in the last 30 days',
                                style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xff008490))),
                          ],
                        ),
                      )
                    ],
                  ),
                  Center(child: Text('Completed Pledges Content')),
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
