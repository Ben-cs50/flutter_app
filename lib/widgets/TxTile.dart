import 'package:flutter/material.dart';
import 'package:expensetracker/model/transaction.dart';
import 'package:intl/intl.dart';


class TxTile extends StatelessWidget {
  TxTile({super.key, required this.transaction});
  final TransactionModel transaction;
  final oCcy = new NumberFormat("#,##0.00", "en_US");

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        height: 70,
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 50,
                width: 50,
                 
                decoration: BoxDecoration(
                  color: Colors.yellow.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.card_travel, size: 18, color: Colors.white),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      transaction.category,
                      maxLines: 1,

                      style: TextStyle(
                        color: Colors.amber,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                       transaction.name,
                      maxLines: 1,
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ],

                  
                ),
               
              ),
              // amount column
               Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${transaction.isIncoming ? '+' : '-'}\KES ${oCcy.format(transaction.amount)}',
                        style: TextStyle(
                        color: Colors.amber,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      
                      
                    ),
                     Text(
                      // transaction.name, 
                      'date to be here',
                      style: TextStyle(color: Colors.white, fontSize: 14),

                    
                    ),
                  ],
                ),
              // Icon(
              //   transaction.isIncoming
              //       ? Icons.arrow_downward
              //       : Icons.arrow_upward,
              //   size: 18,
              //   color: transaction.isIncoming ? Colors.green : Colors.red,
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
