import 'package:bigul_payment_module/core/constants/colors.dart';
import 'package:flutter/material.dart';

class PledgeListItem {
  final String title;
  final int quantity;
  final int margin;
  final int haircut;

  PledgeListItem({
    required this.title,
    required this.quantity,
    required this.margin,
    required this.haircut,
  });
}

class PledgeListWidget extends StatefulWidget {
  final List<PledgeListItem> items;
  final Function(List<String>) onSelectionChanged;

  const PledgeListWidget({
    super.key,
    required this.items,
    required this.onSelectionChanged,
  });

  @override
  State<PledgeListWidget> createState() => _PledgeListWidgetState();
}

class _PledgeListWidgetState extends State<PledgeListWidget> {
  bool selectAll = false;
  Set<int> selectedIndices = {};

  void _updateSelection() {
    if (selectAll) {
      widget
          .onSelectionChanged(widget.items.map((item) => item.title).toList());
    } else {
      widget.onSelectionChanged(
          selectedIndices.map((i) => widget.items[i].title).toList());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        color: Colors.grey[100],
        padding: const EdgeInsets.all(8.0),
        width: 328,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Select All Option
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Checkbox(
                      value: selectAll,
                      onChanged: (value) {
                        setState(() {
                          selectAll = value ?? false;
                          if (selectAll) {
                            selectedIndices = Set.from(
                                List.generate(widget.items.length, (i) => i));
                          } else {
                            selectedIndices.clear();
                          }
                          _updateSelection();
                        });
                      },
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4)),
                    ),
                    const Text(
                      "Select All",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 180,
                  height: 42,
                  padding: const EdgeInsets.fromLTRB(10, 11, 10, 11),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Center(
                    child: TextField(
                      decoration: const InputDecoration(
                        hintText: 'Search Stocks',
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                        prefixIcon: Icon(Icons.search, size: 20),
                      ),
                      style: const TextStyle(
                        fontSize: 14,
                      ),
                      onChanged: (value) {
                        // Implement search functionality if needed
                      },
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // List of cards
            SizedBox(
              height: 300, // Adjust as needed
              child: ListView.builder(
                itemCount: widget.items.length,
                itemBuilder: (context, index) {
                  return Card(
                      elevation: 0,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      margin: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Checkbox(
                              value:
                                  selectAll || selectedIndices.contains(index),
                              onChanged: (value) {
                                setState(() {
                                  if (value == true) {
                                    selectedIndices.add(index);
                                  } else {
                                    selectedIndices.remove(index);
                                  }
                                  // If all are checked, set selectAll true; else false
                                  if (selectedIndices.length ==
                                      widget.items.length) {
                                    selectAll = true;
                                  } else {
                                    selectAll = false;
                                  }
                                  _updateSelection();
                                });
                              },
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4)),
                            ),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  // Left side: Title and Qty
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        widget.items[index].title,
                                        textAlign: TextAlign.start,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Qty: ${widget.items[index].quantity}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () {},
                                            icon: Icon(Icons.edit_square,
                                                size: 14,
                                                color: Colors.grey[600]),
                                            padding: EdgeInsets.zero,
                                            constraints: const BoxConstraints(),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                  // Right side: Margin and Haircut
                                  Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Margin: ₹${widget.items[index].margin}  ',
                                        style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      Container(
                                        margin: const EdgeInsets.all(6.0),
                                        padding: const EdgeInsets.all(6.0),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            color: const Color.fromARGB(
                                                86, 31, 143, 255)),
                                        child: Text(
                                          '${widget.items[index].haircut}% haircut',
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: AppColors.primaryColor,
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
