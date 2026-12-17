import 'package:expensetracker/model/transaction.dart';
import 'package:expensetracker/widgets/TxTile.dart';
import 'package:flutter/material.dart';
import 'package:expensetracker/pages/analytics.dart';
import 'package:intl/intl.dart';

class ActivityPage extends StatefulWidget {
  ActivityPage({super.key, this.activeFilter = "All"});
  String activeFilter;

  @override
  State<ActivityPage> createState() => _AtivityPageState();
}

class _AtivityPageState extends State<ActivityPage> {
  @override
  Widget build(BuildContext context) {
    List<TransactionModel> transactions = [
      TransactionModel(
        isIncoming: false,
        name: 'Kenya Power',
        type: 'expense',
        date: DateTime(2026, 09, 23),
        amount: 3000,
        category: 'Utilities',
      ),
      TransactionModel(
        isIncoming: true,
        name: 'Uber',
        type: 'income',
        date: DateTime(2026, 09, 23),
        amount: 30000,
        category: 'Transport',
      ),
      TransactionModel(
        isIncoming: false,
        name: 'QuickMart',
        type: 'expense',
        date: DateTime(2026, 09, 24),
        amount: 400,
        category: 'Shopping',
      ),
      TransactionModel(
        isIncoming: false,
        name: 'SAF-HOME',
        type: 'expense',
        date: DateTime(2026, 09, 2),
        amount: 2500,
        category: 'Internet',
      ),
      TransactionModel(
        isIncoming: false,
        name: 'Carrefour',
        type: 'expense',
        date: DateTime(2026, 09, 21),
        amount: 800,
        category: 'Groceries',
      ),
      TransactionModel(
        isIncoming: false,
        name: 'Carrefour',
        type: 'expense',
        date: DateTime(2026, 09, 28),
        amount: 2000,
        category: 'Shopping',
      ),
      TransactionModel(
        isIncoming: false,
        name: 'Java House',
        type: 'expense',
        date: DateTime(2026, 09, 29),
        amount: 2000,
        category: 'Food',
      ),
    ];
    String dateHeader(DateTime cdate) {
      DateTime now = DateTime.now();

      DateTime today = new DateTime(now.year, now.month, now.day);
      if (cdate == today) {
        return "Today";
      }
      DateTime yesterday = today.subtract(Duration(days: 1));
      if (cdate == yesterday) {
        return "Yesterday";
      }

      return DateFormat.yMMMMEEEEd().format(cdate);

      // return cdate.toIso8601String();
    }

    final sortedTransactions = [...transactions]
      ..sort((a, b) => b.date.compareTo(a.date));

    Map<DateTime, List<TransactionModel>> grouped = {};
    for (final tx in sortedTransactions) {
      final txDate = new DateTime(tx.date.year, tx.date.month, tx.date.day);
      grouped.putIfAbsent(txDate, () => []);
      grouped[txDate]!.add(tx);
    }
    final dates = grouped.keys.toList();

    return Stack(
      children: [
      
        SizedBox(
          height: MediaQuery.heightOf(context),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 30, 10, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 5),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: dates.length,
                    itemBuilder: (BuildContext context, int index) {
                      final cdate = dates[index];
                      final dateTransanctions = grouped[cdate];
                      for (var element in dateTransanctions!) {
                        print(element.toJson());
                      }
          
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: MediaQuery.of(context).size.width,
                            // decoration: BoxDecoration(color: Colors.white),
                            child: Text(
                              dateHeader(cdate),
                              style: TextStyle(color: Colors.white, fontSize: 14),
                            ),
                          ),
                          ...dateTransanctions!.map((tx) {
                            return TxTile(transaction: tx);
                          }),
                        ],
                      );
          
                      // return ListTile(
                      //   leading: const Icon(Icons.list),
                      //   trailing: Text(
                      //     sortedTransactions[index].name,
                      //     style: TextStyle(color: Colors.white, fontSize: 24),
                      //   ),
                      // );
                      //
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
          Positioned(
                top: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              FilterCard(
                title: "All",
                onTap: () {
                  setState(() {
                    widget.activeFilter = "All";
                  });
                },
                isActive: widget.activeFilter == "All",
              ),
              const SizedBox(width: 10),
              FilterCard(
                isActive: widget.activeFilter == "Groceries",
                onTap: () {
                  setState(() {
                    widget.activeFilter = "Groceries";
                  });
                },
                title: "Groceries",
                // color: Colors.green,
              ),
              const SizedBox(width: 10),
              FilterCard(
                isActive: widget.activeFilter == "Shopping",
                onTap: () {
                  setState(() {
                    widget.activeFilter = "Shopping";
                  });
                },
                title: "Shopping",
                // color: Colors.green,
              ),
              const SizedBox(width: 10),
              FilterCard(
                isActive: widget.activeFilter == "Food",
                onTap: () {
                  setState(() {
                    widget.activeFilter = "Food";
                  });
                },
                title: "Food",
                // color: Colors.green,
              ),
              const SizedBox(width: 10),
              FilterCard(
                isActive: widget.activeFilter == "Transport",
                onTap: () {
                  setState(() {
                    widget.activeFilter = "Transport";
                  });
                },
                title: "Transport",
                // color: Colors.orange,
              ),
              const SizedBox(width: 10),
              FilterCard(
                isActive: widget.activeFilter == "Utilities",
                onTap: () {
                  setState(() {
                    widget.activeFilter = "Utilities";
                  });
                },
                title: "Utilities",
                // color: Colors.white,
              ),
              const SizedBox(width: 10),
              FilterCard(
                isActive: widget.activeFilter == "Internet",
                onTap: () {
                  setState(() {
                    widget.activeFilter = "Internet";
                  });
                },
                title: "Internet",
                // color: Colors.pink,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class FilterCard extends StatelessWidget {
  FilterCard({
    super.key,
    required this.title,
    required this.onTap,
    required this.isActive,
    this.color = const Color.fromARGB(255, 5, 97, 40),
  });

  final String title;
  Color color;
  GestureTapCallback? onTap;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 30,
        constraints: BoxConstraints(minWidth: 40),
        decoration: BoxDecoration(
          color: isActive ? color : const Color.fromARGB(255, 250, 250, 250),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
          child: Center(
            child: Text(
              title,
              style: TextStyle(color: isActive ? Colors.white : Colors.black),
            ),
          ),
        ),
      ),
    );
  }
}
